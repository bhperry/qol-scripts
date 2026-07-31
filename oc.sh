if which oc &>/dev/null; then
    etcd-size() {
        oc exec -n openshift-etcd $(oc get pods -n openshift-etcd -l app=etcd -o jsonpath='{.items[0].metadata.name}') -c etcd -- etcdctl endpoint status --write-out=table
    }
fi
