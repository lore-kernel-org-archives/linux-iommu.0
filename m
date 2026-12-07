Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677211;
	b=XHhLPLuxQw7f3MESU7F0qHaYCRvbuthz2DZKQDxsdyDX7kJ0aOsUoKu6bZczaljeyX9D
	 S/kutzI/4HMQfLUd904uT/UxelHNz5sZv4cZ5kTH2twfTQoziguBeLOD7mrfxNcyZMJtp
	 S2GwZ4w+3pZ+zXlIl9DI7Q1T8/FId/GwzmbV0XfzlUT6ITfDHiK1ZQs2fElUMx/kH+BUA
	 NTPxq+SAhZuyDn8cfMOl37tuopTCsS6cL1LP5R046dRq7p3a4fq12lBTw9uzjzYwrq7B5
	 e4mrBCOZtqCJnNXULFojr2j/FCpOpZE/3mjcj/U3WapR3+41TaHiB3rTZrrYLSaQZcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PuK+Q0h64mgElukUtpDSKQS5U7k199aeHSZxmRKxoEU=;
	b=VSl+byxCA+Uq9KJRZ4CIs3uFZLUdcKIrYjesX9ogVfamFfNOOA/LTJBvGMVQ+ODgSl0t
	 /49WDQLb92o0yWvxO/yJcM0aEXMHqqL3kXUM+W4i4EdBplCIkP8n1qgThWZEHpbHwYPld
	 Md2ZfmLXvZZJn0GaOClSvJnYX409ERO/nvXsWV5rj9DfSlvCn+mZvXKhl6LHrM70+3kHn
	 3Rypv63LC8oGqzAluVtPLbDTVB3BA6dlGKlMKow6QHxK0XfvEO/gy0qdnySwNqgfokaDx
	 IiB/b+jKHJeCwn9CFzdkbRvi83Ww0MeRGIQ9Rc3e33dZd8eemlGleIXiVnggB0ph4Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBJIxbbu;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626F5606A33E
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 21:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626F5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBJIxbbu
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1933771a91.1
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 13:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677210; x=1797282010; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PuK+Q0h64mgElukUtpDSKQS5U7k199aeHSZxmRKxoEU=;
        b=mBJIxbbu4dlmiLr+CtIPQjl7I7u5Lg+S49rOiFF4lInzA9nKND8BxPBBcGSjLJLId+
         Pszu9AMQAWkjXd/nBv9S6FoUDqWOhZGhTeRSSvD061kKDSQyAOShyc6WxM5WVB3GOVAT
         vErntxTpYpShn8bh7xoI+/Dam1bAisZVFPgjWRuFE0m08s/zDDKwTfn2BSa1qMrZRAGD
         NyfEjAzt5NzgB8j3li5RTtL2+8FaHXck7CBG924Xpaeum0ZQCOgVuTl1SSTDD/quKW2k
         I4PSl9QzP/KmD7tdfW2xK5F4wI4PEnzNQzptkuVuRTnyC212ULatRHfM9e6i9uLzJSYN
         2F0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677210; x=1797282010;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PuK+Q0h64mgElukUtpDSKQS5U7k199aeHSZxmRKxoEU=;
        b=i0Sms4DSBT3LAzScEy7h6nmsPhlvfA8cVvfGKb9WFqABDcuE/W5TkoKLr//p11EmXq
         lbsCaQ537oNY4xZrfyx0Wz3QSluLf1kmRYz4R8StWfy+z/tNZX3raHcQDCh8i0rDMRZ2
         lt/Geq6CjC7cQJo00C24OAQuuZmdC0V/fLQH2uYXUWiLMTN96T8Z55gKGvLeFNBfKBoc
         VsYvkflTFGY4YCnNrZPLOc0uK7hU6w8Ed/jqPcpYSTklpWrdC2zY1lgoKTBPjE2RLp47
         Q3j1IQNRaAUmj+qzuMVoFYHM/xjE4oIicYom397JjiAlsWt9B9DG963eOELSrzQOmbRj
         SZog==
X-Forwarded-Encrypted: i=1; AL+hErFyNhQUCi9eT1o9SKTC00lPA1NHgrDcv6OdUBhqe3vJ5dEq5dIU4upzu1PXeZE/3M0/0VUs/Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uGkppDiFZTew9REn1mIYooDNYO6WT/sVkSai84GAb2FN3fib+6e
	xE6NHn90zzeLbaUiDVxehkzWidlPAG3Cx29To60KWPtm0CYUMuGgp64NPssj5g==
X-Gm-Gg: AZFdTZcgzPTYOXjjHmP8SVqOD/lHO5xGLgKZWFWldXyRANJOOvOYdDExqL0iGozHPX/
	lSF83suucu2HzaPh5vOhlVUUSfQturnH4Sfe2O5BBKksyW1hPsB/BYvg3hzC2kbur0XTBv9nfiR
	1Ea6RQ9MKLxQFTxP1n8yoQ6mLeRuXlmmH4febHao0n65zZFrIXi0F5EspHXy6q+MReM7CMqFZ/r
	eBr5WoQFvg38HAGA1YH9fSkQCoXjvvxH/mUhryf6kPDMI+B8HdvXUKcgF2M/3M7DyLX5hLL5SBx
	wGeQDhwDXW/Nvam0HXfqBhg1FBkP/K7bggteWdpXjxEpurAjtUVsPSsFlHT3XUgSnBsEPlE6LHW
	q2UjAoo/HRaTwxFfD33CKdOhCMZUyYlyd4PzGCHhxzCYVfwV5Hm7P7x6rWRRurgBkJf38QDcLkk
	JGs1lO8Mx9+fMg6cgS+2FtGWIk25sA92+sJmKLpXzSw8b39ROVE+R4+K0dHwEy+oXQFZrNg4NVT
	kDwoqH47GWue0MeO5ZDSYPAgXEdESpdFkOSIeIIR56M2Q19/eyL6wJsJQfEYr5GGpJ3Z5NgKXKy
	43zFWsbFw/joKNfo0KIaua6BQipDCLTz+grO12OEtkQnWY7DO1y3UKBlwWxy4chH8W229IJelx0
	AOwGAhZZD6fAhXiCGI8blty1Ai9kQsqdNh9sGUGXY1bTRA3TOBlAYef+rQrgWx4G3RApxdnU7+g
	==
X-Received: by 2002:a17:90b:528a:b0:3b5:a3:4439 with SMTP id 98e67ed59e1d1-3b5e0604fd2mr10755831a91.26.1796677209296;
        Mon, 07 Dec 2026 13:00:09 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda8849sm813945a91.8.2026.12.07.13.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:00:08 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,
	linux-pci@vger.kernel.org,
	iommu@lists.linux.dev,
	torvalds@linux-foundation.org,
	gregkh@linuxfoundation.org,
	kuba@kernel.org,
	bhelgaas@google.com,
	robin.murphy@arm.com,
	saeedm@nvidia.com,
	leonro@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com
Subject: [PATCH bpf-next 09/12] selftests: drv-net: Test bugs in a NIC driver in BPF
Date: Mon,  7 Dec 2026 20:58:55 +0000
Message-ID: <20261207205900.4033348-10-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

A bug in a NIC driver must not crash the kernel, and the fix must not need
a reboot. Test both with two igb cards in QEMU. The header of bpf_nic.sh
says how to run it.

The test triggers 17 bugs, one at a time:

  load the buggy driver
    -> traffic works
    -> trigger the bug
    -> the kernel log or a counter shows that it fired
  load the good driver
    -> the netdev is the same
    -> a TCP connection, opened before the first bug, still works
    -> the kernel has no new taint and no call trace

The bugs:

  memory        NULL pointer, overrun of a ring, ring that was freed
  loops         endless loops in poll() and in an op that sleeps
  kfuncs        junk in their arguments, register outside of BAR 0,
                bpf_throw()
  DMA           address in kernel memory
  data path     frames that never complete, poll() that is never idle,
                buffer that is posted while it is lent

The test also covers traffic, an update, an update that fails, frames that
wait in a socket over an update, and the return of the card to the driver
in C.

The build needs clang. So the directory is in SKIP_TARGETS, as bpf is.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 MAINTAINERS                                   |   1 +
 tools/testing/selftests/Makefile              |   3 +-
 .../selftests/drivers/net/bpf_nic/Makefile    |  27 ++
 .../drivers/net/bpf_nic/bad_probe.bpf.c       |   4 +
 .../selftests/drivers/net/bpf_nic/bpf_nic.sh  | 355 ++++++++++++++++++
 .../selftests/drivers/net/bpf_nic/buggy.bpf.c | 144 +++++++
 .../selftests/drivers/net/bpf_nic/config      |  15 +
 .../selftests/drivers/net/bpf_nic/settings    |   1 +
 8 files changed, 549 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/drivers/net/bpf_nic/Makefile
 create mode 100644 tools/testing/selftests/drivers/net/bpf_nic/bad_probe.bpf.c
 create mode 100755 tools/testing/selftests/drivers/net/bpf_nic/bpf_nic.sh
 create mode 100644 tools/testing/selftests/drivers/net/bpf_nic/buggy.bpf.c
 create mode 100644 tools/testing/selftests/drivers/net/bpf_nic/config
 create mode 100644 tools/testing/selftests/drivers/net/bpf_nic/settings

diff --git a/MAINTAINERS b/MAINTAINERS
index 6ce4be7da3d0..e24f143a8ba1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5218,6 +5218,7 @@ S:	Maintained
 F:	Documentation/networking/bpf_nic.rst
 F:	drivers/net/bpf_nic/
 F:	tools/testing/selftests/bpf/*/bpf_nic*
+F:	tools/testing/selftests/drivers/net/bpf_nic/
 
 BPF [RINGBUF]
 M:	Andrii Nakryiko <andrii@kernel.org>
diff --git a/tools/testing/selftests/Makefile b/tools/testing/selftests/Makefile
index 07c3719f8b04..daec83f0dfff 100644
--- a/tools/testing/selftests/Makefile
+++ b/tools/testing/selftests/Makefile
@@ -24,6 +24,7 @@ TARGETS += drivers/ntsync
 TARGETS += drivers/s390x/uvdevice
 TARGETS += drivers/net
 TARGETS += drivers/net/bonding
+TARGETS += drivers/net/bpf_nic
 TARGETS += drivers/net/netconsole
 TARGETS += drivers/net/team
 TARGETS += drivers/net/virtio_net
@@ -168,7 +169,7 @@ endif
 # User can optionally provide a TARGETS skiplist. By default we skip
 # targets using BPF since it has cutting edge build time dependencies
 # which require more effort to install.
-SKIP_TARGETS ?= bpf sched_ext
+SKIP_TARGETS ?= bpf drivers/net/bpf_nic sched_ext
 ifneq ($(SKIP_TARGETS),)
 	TMP := $(filter-out $(SKIP_TARGETS), $(TARGETS))
 	override TARGETS := $(TMP)
diff --git a/tools/testing/selftests/drivers/net/bpf_nic/Makefile b/tools/testing/selftests/drivers/net/bpf_nic/Makefile
new file mode 100644
index 000000000000..f96caaef277f
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/bpf_nic/Makefile
@@ -0,0 +1,27 @@
+# SPDX-License-Identifier: GPL-2.0
+
+TEST_PROGS := bpf_nic.sh
+
+TEST_GEN_FILES := \
+	bpf_nic_bad_probe \
+	bpf_nic_buggy \
+	bpf_nic_igb \
+# end of TEST_GEN_FILES
+
+TEST_INCLUDES := \
+	$(wildcard ../../../net/lib/sh/*.sh) \
+	../../../net/lib.sh \
+# end of TEST_INCLUDES
+
+EXTRA_CLEAN = $(OUTPUT)/*.bpf.o* $(OUTPUT)/bpftool
+
+include ../../../lib.mk
+
+export CLANG ?= clang
+PROGS := $(top_srcdir)/drivers/net/bpf_nic/progs
+
+# The Makefile of the drivers builds them all, and bpftool with the first one
+$(TEST_GEN_FILES): $(wildcard *.c $(PROGS)/*.[ch] $(PROGS)/../ops.h)
+	$(MAKE) -C $(PROGS) CC="$(CC)" OUTPUT=$(@D) VPATH=$(CURDIR) $@
+
+.NOTPARALLEL:
diff --git a/tools/testing/selftests/drivers/net/bpf_nic/bad_probe.bpf.c b/tools/testing/selftests/drivers/net/bpf_nic/bad_probe.bpf.c
new file mode 100644
index 000000000000..b4d62d23c384
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/bpf_nic/bad_probe.bpf.c
@@ -0,0 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0
+/* igb with too little memory. Its probe() fails half way. */
+#define HEAP_END	(HEAP_START + BIT(20))
+#include "bpf_nic/progs/igb.bpf.c"
diff --git a/tools/testing/selftests/drivers/net/bpf_nic/bpf_nic.sh b/tools/testing/selftests/drivers/net/bpf_nic/bpf_nic.sh
new file mode 100755
index 000000000000..656fea2abc9c
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/bpf_nic/bpf_nic.sh
@@ -0,0 +1,355 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Drive a card with the igb driver in BPF. Then load that driver with bugs in
+# it, trigger them one by one, and load the fix after each. The kernel, the
+# netdev and one TCP connection have to outlive them all.
+#
+# The test takes over two Intel 82576 that are wired to each other. To run it:
+#
+# 1. Build a kernel from defconfig and the file "config" of this directory.
+# 2. Run make in this directory. It needs clang 21.
+# 3. Boot the kernel with "intel_iommu=on page_poison=1 no_timer_check" in
+#    qemu-system-x86_64, with
+#
+#    -machine q35,kernel-irqchip=split -cpu max -smp 4 -m 4G
+#    -device intel-iommu,intremap=on,eim=on
+#    -device pcie-root-port,id=rp1,chassis=1 -netdev hubport,id=h1,hubid=0
+#    -device pcie-root-port,id=rp2,chassis=2 -netdev hubport,id=h2,hubid=0
+#    -device igb,bus=rp1,netdev=h1 -device igb,bus=rp2,netdev=h2
+#
+#    On arm64, use -machine virt,gic-version=3,iommu=smmuv3 and no intel-iommu.
+#
+# 4. As root in the guest, which needs ip, ping and socat:
+#
+#    NIC=0000:01:00.0 PEER=0000:02:00.0 ./bpf_nic.sh
+
+# shellcheck disable=SC2329
+ALL_TESTS="test_traffic test_update test_slow_reader test_bugs test_unbind"
+
+: "${WAIT_TIMEOUT:=60}"
+DIR=$(dirname "$0")
+source "$DIR"/../../../net/lib.sh
+
+PCI=/sys/bus/pci/devices
+IGB=/sys/bus/pci/drivers/igb
+PEER_V4=192.0.2.2
+PEER_V6=2001:db8::2
+
+load()
+{
+	"$DIR/bpf_nic_$1" "$NIC" "${@:2}"
+}
+
+move_netdev()
+{
+	ip link set dev "$(ls "$PCI/$1/net")" netns "$2" name eth0
+}
+
+setup_netdev()
+{
+	local dev=$1 ns=$2 host=$3
+
+	# udev may be renaming it
+	slowwait "$WAIT_TIMEOUT" move_netdev "$dev" "$ns" 2> /dev/null
+	ip -n "$ns" addr add "192.0.2.$host/24" dev eth0
+	ip -n "$ns" addr add "2001:db8::$host/64" dev eth0 nodad
+	ip -n "$ns" link set eth0 up
+}
+
+netdev_attr()
+{
+	ip netns exec "$NIC_NS" cat "/sys/class/net/eth0/$1"
+}
+
+# Wait until a counter of the netdev has grown
+counted()
+{
+	slowwait_for_counter "$WAIT_TIMEOUT" 100 \
+		netdev_attr "statistics/$1" > /dev/null
+}
+
+# Has the kernel logged the line $1 about the card since begin()?
+logged()
+{
+	dmesg | sed -n "/$NIC_NS: $NAME\$/,\$p" |
+		grep -qE "${NIC#*:}[]:]? $1\$"
+}
+
+ping_peer()
+{
+	ip netns exec "$NIC_NS" ping -W 1 "$@" &> /dev/null
+}
+
+pings_pass()
+{
+	slowwait "$WAIT_TIMEOUT" ping_peer -c 1 "$PEER_V4"
+}
+
+pings_are_lost()
+{
+	! ping_peer -c 3 "$PEER_V4"
+}
+
+# The second write stops the NAPI thread, and waits until it stops polling
+napi_thread_stops()
+{
+	ip netns exec "$NIC_NS" sh -c "cd /sys/class/net/eth0 &&
+		echo 1 > threaded && echo 0 > threaded"
+}
+
+# Send frames that contain an x to the card. RSS spreads the random addresses,
+# so the frames fill the rx rings of all queues.
+flood_with_x()
+{
+	ip netns exec "$PEER_NS" bash -c "
+		ip route replace default via 192.0.2.1
+		for i in {1..2000}; do
+			printf %1400s x > /dev/udp/198.18.\$RANDOM/9
+		done"
+}
+
+# Send $1 bytes to the echo server of the peer, and read the reply late:
+#
+#   reply is in the socket -> run "${@:2}" -> flood_with_x -> read the reply
+read_after()
+{
+	local full=$(($(netdev_attr statistics/rx_bytes) + $1))
+
+	{
+		slowwait "$WAIT_TIMEOUT" until_counter_is ">= $full" \
+			netdev_attr statistics/rx_bytes > /dev/null &&
+			"${@:2}" && pings_pass && flood_with_x && echo go
+	} | ip netns exec "$NIC_NS" bash -c "
+		sysctl -qw net.ipv4.tcp_rmem='4096 100000000 100000000'
+		exec 3<> /dev/tcp/$PEER_V4/7
+		seq $1 | head -c $1 >&3 &
+		read && timeout $WAIT_TIMEOUT head -c $1 <&3"
+}
+
+# The peer sends no x in its reply. Does the flood write one over it?
+frames_change()
+{
+	read_after 100000 true | grep -q x
+}
+
+# Ping the peer in the background until finish()
+keep_pinging()
+{
+	ip netns exec "$NIC_NS" ping -i 0.02 "$@" "$PEER_V4" &> /dev/null &
+	defer kill_process $!
+}
+
+begin()
+{
+	RET=0
+	NAME=$1
+	echo "$NIC_NS: $NAME" > /dev/kmsg
+	defer_scope_push
+}
+
+# This has to hold after each test
+finish()
+{
+	local reply
+
+	pings_pass
+	check_err $? "pings are lost"
+
+	echo "$NAME" >&"${CONN[1]}" &&
+		read -r -t "$WAIT_TIMEOUT" -u "${CONN[0]}" reply
+	[ "$reply" = "$NAME" ] ||
+		check_err 1 "the TCP connection is lost"
+	[ "$(netdev_attr ifindex)" = "$IFINDEX" ] ||
+		check_err 1 "the netdev is not the same"
+	[ "$(< /proc/sys/kernel/tainted)" = "$TAINTED" ] ||
+		check_err 1 "the kernel has a new taint"
+	dmesg | sed -n "/$NIC_NS: /,\$p" | grep -qi "call trace" &&
+		check_err 1 "the kernel has logged a call trace"
+
+	defer_scope_pop
+	log_test "$NAME" "$@"
+}
+
+# A ping that fills a frame, 6M over TCP, and a datagram that needs padding
+traffic()
+{
+	local name=$1 addr=$2 size=$3
+
+	begin "$name"
+	slowwait "$WAIT_TIMEOUT" ping_peer -c 1 -M "do" -s "$size" "$addr"
+	check_err $? "pings of $size bytes are lost"
+
+	[[ $addr = *:* ]] && addr="[$addr]"
+	seq 1000000 | ip netns exec "$NIC_NS" \
+		socat -t "$WAIT_TIMEOUT" -T "$WAIT_TIMEOUT" - "TCP:$addr:7" |
+		cmp -s - <(seq 1000000)
+	check_err $? "TCP does not echo what was sent"
+
+	echo x | ip netns exec "$NIC_NS" \
+		socat -t "$WAIT_TIMEOUT" - "UDP:$addr:7,readbytes=2" | grep -q x
+	check_err $? "UDP does not echo what was sent"
+	finish
+}
+
+test_traffic()
+{
+	traffic "IPv4" "$PEER_V4" 1472
+	traffic "IPv6" "$PEER_V6" 1452
+	in_all_ns ip link set eth0 mtu 9000
+	traffic "MTU 9000" "$PEER_V4" 8972
+	in_all_ns ip link set eth0 mtu 1500
+}
+
+test_update()
+{
+	begin "update under traffic"
+	keep_pinging -l 32
+	counted rx_packets && load igb
+	check_err $? "cannot update"
+	finish
+
+	begin "update that fails, and the old driver runs again"
+	! load bad_probe 2> /dev/null && logged "probe failed: -12"
+	check_err $? "probe() did not fail"
+	finish
+}
+
+down_up()
+{
+	ip -n "$NIC_NS" link set eth0 down && ip -n "$NIC_NS" link set eth0 up
+}
+
+# The frames that wait are lent, not copied. Bug early_post shows this: with it
+# the flood overwrites them.
+test_slow_reader()
+{
+	begin "frames wait in a socket over down and up"
+	read_after 100000 down_up | cmp - <(seq 100000 | head -c 100000)
+	check_err $? "the link stays down, or the frames have changed"
+	finish
+
+	# 6M is more than the driver can lend, so it has to copy the rest
+	begin "frames wait in a socket over an update"
+	read_after 6000000 load igb | cmp - <(seq 6000000 | head -c 6000000)
+	check_err $? "the queue has stopped, or the frames have changed"
+	finish
+}
+
+# Trigger one bug, then load the fix:
+#
+#   load buggy -> ping triggers bug $1 -> wait for $3 -> run "${@:4}"
+#              -> load igb
+#
+# $3 proves that the bug has fired. It is a line of the log, or a counter if the
+# kernel does not notice the bug. Each check in "${@:4}" has to pass.
+bug()
+{
+	local nr=$1 name=$2 proof=$3 expect
+
+	begin "bug $name"
+	load buggy && pings_pass && ! logged ".* failed: .*"
+	check_err $? "the driver does not work before the bug"
+
+	# BUG_LEN + nr, less the headers
+	keep_pinging -s $((1200 + nr - 42))
+	if [[ $proof = rx_* ]]; then
+		counted "$proof" && ! logged ".* failed: .*"
+	elif [[ $proof = iommu_fault ]]; then
+		# In the words of VT-d or SMMUv3
+		slowwait "$WAIT_TIMEOUT" logged "(fault addr|.* iova:) .*"
+	else
+		slowwait "$WAIT_TIMEOUT" logged "$proof"
+	fi
+	check_err $? "the bug did not fire as it should"
+	for expect in "${@:4}"; do
+		"$expect"
+		check_err $? "not true with the bug: $expect"
+	done
+
+	load igb
+	check_err $? "cannot load the fix"
+	finish "$proof"
+}
+
+test_bugs()
+{
+	# -125 is -ECANCELED
+	bug 1  null_ptr   "poll failed: -125"
+	bug 2  overrun    "xmit failed: -125"
+	bug 3  free_ring  "poll failed: -125"
+	bug 4  spin       "poll failed: -125"
+	bug 5  huge_bound "poll failed: -125"
+	bug 6  wait       "service failed: -125"
+	bug 7  throw      "poll failed: -5"
+	bug 8  lost_tx    "xmit failed: -110"
+	# This bug fires only once, so the restart by the kernel is enough
+	bug 9  once       "poll failed: -125" pings_pass
+	bug 10 junk_rx    rx_dropped          pings_pass
+	bug 11 junk_done  rx_missed_errors    pings_pass
+	bug 12 wild_reg   rx_missed_errors    pings_pass
+	bug 13 wild_dma   iommu_fault         pings_are_lost
+	bug 14 never_idle rx_dropped          pings_are_lost napi_thread_stops
+	bug 15 junk_lend  rx_dropped          pings_pass
+	bug 16 wait_busy  "poll failed: -125"
+	bug 17 early_post rx_missed_errors    frames_change
+}
+
+test_unbind()
+{
+	begin "unbind under traffic, back to the driver in C"
+	keep_pinging -l 32
+	counted rx_packets && load igb off && [ -e "$IGB/$NIC" ]
+	check_err $? "the driver in C does not get the device"
+	! load bad_probe 2> /dev/null && logged "probe failed: -12" &&
+		setup_netdev "$NIC" "$NIC_NS" 1
+	check_err $? "a first load that fails does not give it back"
+	IFINDEX=$(netdev_attr ifindex)
+	finish
+}
+
+setup()
+{
+	local proto
+
+	TAINTED=$(< /proc/sys/kernel/tainted)
+	setup_ns NIC_NS PEER_NS || exit
+	defer cleanup_all_ns
+	if ! mountpoint -q /sys/fs/bpf; then
+		defer umount /sys/fs/bpf
+		mount -t bpf none /sys/fs/bpf
+	fi
+	defer load igb off
+	defer in_all_ns ip link set eth0 netns $$ name eth%d
+
+	begin "load"
+	if ! load igb; then
+		echo "The driver does not start on $NIC, see dmesg"
+		exit "$ksft_fail"
+	fi
+	setup_netdev "$NIC" "$NIC_NS" 1
+	setup_netdev "$PEER" "$PEER_NS" 2
+	IFINDEX=$(netdev_attr ifindex)
+
+	for proto in TCP6 UDP6; do
+		ip netns exec "$PEER_NS" socat "$proto-LISTEN:7,fork" \
+			EXEC:cat,nofork 2> /dev/null &
+	done
+	coproc CONN {
+		ip netns exec "$NIC_NS" socat - "TCP:$PEER_V4:7,forever"
+	} 2> /dev/null
+	finish || exit
+}
+
+if [ ! -e "$IGB/$NIC/net" ] || [ ! -e "$IGB/$PEER/net" ] ||
+   [ ! -e /sys/bus/pci/drivers/bpf_nic ]; then
+	log_test_skip "needs CONFIG_BPF_NIC, and two igb cards in NIC and PEER"
+	exit "$EXIT_STATUS"
+fi
+require_command socat
+
+trap defer_scopes_cleanup EXIT
+setup
+tests_run
+
+exit "$EXIT_STATUS"
diff --git a/tools/testing/selftests/drivers/net/bpf_nic/buggy.bpf.c b/tools/testing/selftests/drivers/net/bpf_nic/buggy.bpf.c
new file mode 100644
index 000000000000..07e4f7a1d021
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/bpf_nic/buggy.bpf.c
@@ -0,0 +1,144 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * The igb driver with bugs. It works until it sends a ping in a frame of
+ * BUG_LEN + n bytes, which triggers bug n. All bugs except ONCE come back after
+ * a restart of the driver. An update to the igb driver fixes them.
+ */
+#define driver igb_driver
+#include "bpf_nic/progs/igb.bpf.c"
+#undef driver
+
+#define BUG_LEN	1200
+
+/* bpf_nic.sh has the same numbers */
+enum {
+	NONE, NULL_PTR, OVERRUN, FREE_RING, SPIN, HUGE_BOUND, WAIT, THROW,
+	LOST_TX, ONCE, JUNK_RX, JUNK_DONE, WILD_REG, WILD_DMA, NEVER_IDLE,
+	JUNK_LEND, WAIT_BUSY, EARLY_POST, NR_BUGS
+};
+
+void bpf_throw(u64 cookie) __ksym;
+
+static u32 bug;
+
+/*
+ * Returns a random number, as if it came from a bad descriptor. The kernel
+ * ignores most bad numbers. So count each one in rx_missed_errors, where
+ * bpf_nic.sh can see that the bug has run.
+ */
+static u32 junk(struct bpf_nic *nic)
+{
+	bpf_nic_rx_missed(nic, 1);
+	return bpf_get_prandom_u32();
+}
+
+SEC("struct_ops")
+int BPF_PROG(buggy_xmit, struct bpf_nic *nic, struct bpf_nic_tx *tx)
+{
+	if (bug == NONE && !tx->l4_offset && tx->len - BUG_LEN < NR_BUGS)
+		bug = tx->len - BUG_LEN;
+
+	if (bug == OVERRUN)	/* Into the hole after the pages of the ring */
+		queues[tx->queue].tx_next =
+			ALIGN(IGB_TX_RING, PAGE_SIZE / sizeof(struct igb_desc));
+	return ____igb_xmit(ctx, nic, tx);	/* see BPF_PROG() */
+}
+
+SEC("struct_ops")
+int BPF_PROG(buggy_poll, struct bpf_nic *nic, struct bpf_nic_poll *poll)
+{
+	struct igb_queue __arena *q = &queues[poll->queue];
+	u8 __arena *buf = q->rx_bufs[0].mem;
+
+	switch (bug) {
+	case ONCE:
+		bug = NR_BUGS;
+		for (u32 i = 0; i < nr_queues; i++)
+			queues[i].rx_ring = NULL;
+		break;
+	case NULL_PTR:
+		q->rx_ring = NULL;
+		break;
+	case SPIN:
+		while (READ_ONCE(bug) == SPIN)
+			;
+		break;
+	case HUGE_BOUND:
+		/* A loop of up to 2^32 trips is not cancelled. Make more. */
+		for (u64 i = 0, count = junk(nic) | BIT(33); i < count; i++)
+			bpf_nic_write32(nic, E1000_EIMS, 0);
+		break;
+	case THROW:
+		bpf_throw(-EIO);
+		break;
+	case LOST_TX:
+		igb_clean_rx(nic, poll);
+		return 0;
+	case JUNK_RX:
+		bpf_nic_rx(poll, buf + junk(nic), junk(nic) % 4096, 0, 0);
+		break;
+	case JUNK_DONE:
+		bpf_nic_tx_done(poll, junk(nic));
+		break;
+	case WILD_REG:
+		/* Past the end of the BAR */
+		bpf_nic_write32(nic, junk(nic) | BIT(20), ~0);
+		break;
+	case WILD_DMA:
+		/* Without the IOMMU this is memory of the kernel on x86 */
+		for (u32 i = 0; i < IGB_RX_RING; i++)
+			q->rx_ring[i].lo = junk(nic) % BIT(26);
+		break;
+	case NEVER_IDLE:
+		for (u32 i = 0; i < poll->budget; i++)
+			bpf_nic_rx(poll, buf, 0, 0, BPF_NIC_RX_ERROR);
+		break;
+	case JUNK_LEND:
+		/* Buffers, rings, and the holes between them */
+		bpf_nic_rx(poll, buf + junk(nic) % BIT(24), junk(nic) % 4096, 0,
+			   BPF_NIC_RX_LEND);
+		break;
+	case WAIT_BUSY:
+		/*
+		 * An endless loop: the stack gets the frame after poll() has
+		 * returned, so the buffer is busy until then.
+		 */
+		bpf_nic_rx(poll, buf, BUG_LEN, 0, BPF_NIC_RX_LEND);
+		while (bpf_nic_rx_busy(poll, buf, IGB_RX_BUF))
+			;
+		break;
+	case EARLY_POST:
+		/* A buffer that is its own spare is posted while it is lent */
+		for (u32 i = 0; i < IGB_RX_RING; i++)
+			q->rx_bufs[i].spare = q->rx_bufs[i].mem;
+		junk(nic);
+		break;
+	}
+	return ____igb_poll(ctx, nic, poll);
+}
+
+SEC("struct_ops.s")
+int BPF_PROG(buggy_service, struct bpf_nic *nic)
+{
+	while (READ_ONCE(bug) == WAIT)
+		bpf_nic_sleep(nic, 1000);
+
+	if (bug == FREE_RING)
+		for (u32 i = 0; i < nr_queues; i++)
+			bpf_arena_free_pages(&arena, queues[i].rx_ring, 1);
+	return ____igb_service(ctx, nic);
+}
+
+SEC(".struct_ops.link")
+struct bpf_nic_ops driver = {
+	.probe		= (void *)igb_probe,
+	.remove		= (void *)igb_remove,
+	.open		= (void *)igb_open,
+	.close		= (void *)igb_close,
+	.configure	= (void *)igb_configure,
+	.service	= (void *)buggy_service,
+	.xmit		= (void *)buggy_xmit,
+	.tx_flush	= (void *)igb_tx_flush,
+	.poll		= (void *)buggy_poll,
+	.irq_enable	= (void *)igb_irq_enable,
+};
diff --git a/tools/testing/selftests/drivers/net/bpf_nic/config b/tools/testing/selftests/drivers/net/bpf_nic/config
new file mode 100644
index 000000000000..536af7d80da3
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/bpf_nic/config
@@ -0,0 +1,15 @@
+CONFIG_BPF_JIT=y
+CONFIG_BPF_NIC=y
+CONFIG_BPF_SYSCALL=y
+CONFIG_DEBUG_INFO_BTF=y
+CONFIG_DEBUG_INFO_DWARF_TOOLCHAIN_DEFAULT=y
+CONFIG_DEBUG_INFO_REDUCED=n
+CONFIG_IGB=y
+CONFIG_INTEL_IOMMU=y
+CONFIG_IPV6=y
+CONFIG_IRQ_REMAP=y
+CONFIG_NET_NS=y
+CONFIG_PAGE_POISONING=y
+CONFIG_PCI_MSI=y
+CONFIG_UNWINDER_ORC=y
+CONFIG_X86_X2APIC=y
diff --git a/tools/testing/selftests/drivers/net/bpf_nic/settings b/tools/testing/selftests/drivers/net/bpf_nic/settings
new file mode 100644
index 000000000000..ed8418e8217a
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/bpf_nic/settings
@@ -0,0 +1 @@
+timeout=3600
