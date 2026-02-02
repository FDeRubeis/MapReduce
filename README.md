# MapReduce

This repository contains a simple implementation of a distributed MapReduce application for word counting. It is integrated with common DevOps tools like Docker, Kubernetes and GitLab CI/CD.

## MapReduce

MapReduce [1] is a popular framework that enables distributed data processing through two main operations: Map (e.g. filtering, formatting, ...) and Reduce (e.g. counting, summing, ...). A word-counting task consists in taking a document as input and returning the number of occurrences of each word.

![](./media/MapReduceModel.png)

The application in this repository is based on the Apache Hadoop MapReduce model for word counting [2][3], which begins by splitting the input document into chunks and sending each chunk to the Map service.
- **Map**: The Map service receives the chunks and preprocesses them, for example by removing punctuation, converting to lowercase, etc. Then, it outputs a key–value pair of the form `(word, 1)` for every word encountered.
- **Shuffle**: The Shuffle service groups together all key–value pairs that share the same word. For example, if it receives three `(word, 1)` pairs, it outputs a single grouped entry `(word, [1, 1, 1])`. All pairs for the same word are routed to the same Shuffle worker so that each grouped entry is complete.
- **Reduce**: The Reduce service takes a grouped entry `(word, [1, 1, …])` and sums the 1s to produce the final count for that word.

In this implementation, I use a coordinator to distribute the work among the services and workers [4].

![](./media/MyMapReduce.png)

## Usage

In order to use the service, apply the manifests from the repository:
```bash
>>> kubectl apply -f <path_to_this_repo>/deployments
```

Then, you can perform a POST request to the "coord" service providing the document in the body. For example, from your local workstation:
```bash
>>> kubectl proxy --port=8080 &
>>> curl -X POST http://127.0.0.1:8080/api/v1/namespaces/<coord_namespace>/services/coord/proxy -d "Row, row, row your boat, gently down the stream."
# Output:
{"boat":1,"down":1,"gently":1,"row":3,"stream":1,"the":1,"your":1}
```

## Inspirations & Further Readings

[1] https://en.wikipedia.org/wiki/MapReduce  
[2] https://hadoop.apache.org/docs/stable/hadoop-mapreduce-client/hadoop-mapreduce-client-core/MapReduceTutorial.html  
[3] https://medium.com/@tirthshah100/word-count-in-apache-hadoop-mapreduce-c6ee8e737fb9   
[4] https://medium.com/mitdistributedsys/map-reduce-internals-98e4eec30a3c 