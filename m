Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677156;
	b=RGQM1XZKOHvyTp4pNgWfdCb/XYIzGVr8ayNVwiO86rMHGNhCcDnfOUMDu70NiHGuoofC
	 wvxZr3STcYcENOAWSaugSl3y3/jXqjhCiuyF9dZJJnwAB8HpktiGg6+NOUIn1FctZ+aQF
	 hvoFSuf7fGwNpJXRZbuX2XtXcHo3w6a04rkRxk2WFihpHB1Fj4IhE+MG+Ui14TMhYpTpP
	 kN9GP2whznMMQWiOXOolT/GfcOuLJqR+V8oO0ZsLD5ZOa1qfnIYqB2qOrF05sl0lUZZJC
	 Fkm+M90Y7+MQQhwbNG2q34zwQkZ+TzQue5fpsK7vu9oVnCkF7PSjMc3DraiuveLf1Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TUK9AcVCxHZi8OgfC2P4cq/RoarWqkb9M+UeH0mSb4A=;
	b=Wz3MQvOsa7131ySGS5MUCCmtDEJu9chcmuFYus+Tcs94q2SSxbOse2bI8g3+r0uQOvLw
	 AMrtgXzsyjVUZFOBQudPbDuaXYJCl44gotm9QswMpb8WvDiaGhTB9wbWCs0HAP3mr4crz
	 6kVuy79UeLinAF+xAGBrldS0tkbFlS3oWscrd01J1XNoP0ynkfNukzQl0Oy645OEvV2ig
	 gU2wsFS8kxN+OrDMlVUDFba+v4Y62AcInXcxVl/DefTnCCvYcEfO7S4QbEgav9cr7HTHE
	 51bZMrXH1YnZPodN26vYpSzrDc2+ceVvgzHlAg9o4E/ksKSmgT0IMX5bDfA19gYfcPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZzfOuFx;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6BD606A681
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 20:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE6BD606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZzfOuFx
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so1080385b3a.0
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 12:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677155; x=1797281955; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TUK9AcVCxHZi8OgfC2P4cq/RoarWqkb9M+UeH0mSb4A=;
        b=zZzfOuFxJoPD5KvyG3fRHOccHdb3V5W5Fb+HUwDPHPGgjmjpNSn6+UgWO/fc5bMIkU
         qOg3fZMMRXmp3CQB0ZYFMtVcR/R54GjptWavL6YPtz7/J+C2gk3U+uPRlPSOrWDRES2U
         1HmnCbDbGVckqdLy+rbkcTJPG2EgnN019rccAa6jsF0K5TZlqfDA+Rcn58TfanpEgOxw
         NPRDBpvEaVolcXSY0JO5BxU4FD7YEOqoYujv8c6rZwPxuaGQXEF2pCa2RaxcDsu3BKDQ
         0M+w/I3b3mHERhOUC3SWeI5I1H+gTIfWcMH6siILh6gHBw48ppWKgp8aeBd8hSL9rEJN
         yFGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677155; x=1797281955;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TUK9AcVCxHZi8OgfC2P4cq/RoarWqkb9M+UeH0mSb4A=;
        b=rW6xHbGSGxZBMKrDEzyALWrjjrjMKMW9zOrXEblF05ougrMtyFQU76+PXwHT13H0X+
         J2TNmhbkEqEI1qMELAtBRGMazJBnWXGAlVOcjV30uPp04c2Ymod7YrC2mQZYFPXsLdOQ
         t9v0H7l6n81vAvxRsjGG9l74biSCj6LwJWUO5XHs4gnFKnEk5DjQr8DQT5H31FkkqSA3
         EGQk2SsjelIGmhspBlci3hYTnlixbioE1n/8kAh21fYzvKo9GsncA7i4mFgmVeviaiKn
         cydWPZ+qauIZxsmCMGgK9kRBEgQiKr4P4LQplife1J8kVAJ2BKytBF/GUc+lzJk6964p
         4pvQ==
X-Forwarded-Encrypted: i=1; AL+hErEOVEyXf8nmpIrdSxTC4OBxBtumo9tX3/JuxLYgAoZUOXdOSEqhAhKp0l+aotxff7hi/n/6Bg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9t8OC9l6ifejZeycuYxLnXNHssoO0kpUz72RlNxAnxmZ8kdUEO
	dsQQfa0ZRzhUdTkPxOigKwNUauchYQTH1blcZPbT0epW9Sb7H39F3gnT
X-Gm-Gg: AZFdTZdkK6t4BhzJE4H+QcaNVugGhsSQEU8ZtPFnrkhksF64Hhun1ray+7MAYTFFbJ2
	6MnAT7bTCQurA0TrHQbt+tIPICBb9ddfo8WRGYPh1W/U4kXcQ/i6fsOG9qXmWcdOXmljF8N88XS
	9o8kjN7OCRC8PRyd/O83+6xNkSTWT5jfdahsRUNnTCuETNxGh5PrtsxDwBhS7yh5Mte84vl8hYK
	FHiJLZ4fGrTEQCq6l/SYqkuS3/e1GTwVr6fM0F0FtazW/fo77++3VS5ZOCr1lpHZRxipif0uu9o
	3IANWi5jFJmPsVyT02UrHEWAuiqK4avG2l1hcroBtSeQmLwGNUPDDya2sdItocmiJf0GTkbuvtD
	EP9hC9Elpn88lEGl6JXP9/SOtxE7/o+HltJcF5j4x4ls6XG4ikwElc1LulJkzMJzOvJiSREBshP
	Xg2k4jqE6zDcSNYg1vsdkipqqoJzO6pXho1OSZCgpu8yu2ObFiFIOQhhWcOlmL4zTtc5CibzRH6
	TAi2ABhMBWgaWqyG9q/lE9G+3JEcLVjKvlFp/zho4vP3f9HYiaogpCWm7IRF3Q0bHqoeDa/kSkc
	sr062TZVLDMtbRaJ0tanEyHNXXGuZcbqJ/tpNN1a7w8Po1AWvUddb7Tv8PgbigxxCqC0xg7M/V7
	xZ7b8Bg7Jo/nDTSvvIoumlNYekgFpLXzn7OqdsZ41ysOv/p2FDm2tIlm6Rj3974Hipegd/kUfQQ
	==
X-Received: by 2002:a05:6a00:90a8:b0:8e1:f4ea:1d7c with SMTP id d2e1a72fcca58-8e1f4ea2c96mr3212295b3a.42.1796677154698;
        Mon, 07 Dec 2026 12:59:14 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12abdcbdsm6602528b3a.31.2026.12.07.12.59.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:59:14 -0800 (PST)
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
Subject: [PATCH bpf-next 00/12] net: NIC drivers in BPF
Date: Mon,  7 Dec 2026 20:58:46 +0000
Message-ID: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The goal is a more secure kernel. Most bugs in a NIC driver should no
longer crash the kernel or corrupt its memory.

bpf_nic is sched_ext for NIC drivers. It is less than 2000 lines of C, it
is off by default, and it does not change the stack.

A NIC driver handles input from the network and from the card. A driver in
C can write to all kernel memory. One wrong pointer in it is a crash or a
security hole. A BPF program cannot write to kernel memory. It keeps its
rings and buffers in a BPF arena. So make the driver a BPF program:

  bug in the driver        driver in C              driver in BPF
  -----------------        -----------              -------------
  NULL pointer             kernel crash             driver is restarted
  write past a ring        memory corruption        stays in the arena
  use after free           memory corruption        stays in the arena
  frame length too big     memory corruption        frame is dropped
  wrong DMA address        card can overwrite       IOMMU blocks the card
                           kernel memory
  DMA to a buffer that     card can overwrite       IOMMU blocks the card,
  the kernel has freed     kernel memory            or it hits the arena
  wrong page refcount      memory corruption        driver has no refcounts
  endless loop             CPU lockup               driver is restarted
  ----------------------------------------------------------------------
  after the bug            reboot                   load the fixed driver,
                                                    sockets stay open

The kernel keeps the netdev, the skbs, PCI and the IOMMU. The driver
programs the card:

        sockets, TCP/IP
              ^
              | skbs
              v
  +-----------------------+  ops: xmit, poll, ..  +-----------------------+
  | bpf_nic, in C         | --------------------> | NIC driver, in BPF    |
  |                       |                       |                       |
  | netdev, NAPI, skbs    | <-------------------- | descriptors, doorbells|
  | PCI, interrupts, IOMMU|  kfuncs: rx, tx_copy  | setup of the card     |
  +-----------------------+                       +-----------------------+
              ^                                               ^
              | copy or lend frames                           | load, store
              v                                               v
  +-----------------------------------------------------------------------+
  | arena: rings, buffers, state of the driver                            |
  +-----------------------------------------------------------------------+
              ^
              | DMA. The IOMMU maps pages of the arena and nothing else.
              v
            card

What each side can reach:

            kernel memory    arena              registers (BAR 0)
  driver    read only        read and write     with kfuncs
  card      nothing          mapped pages       -

Send a frame:

  bpf_nic (C)                driver (BPF)               card
  -----------                ------------               ----
  check the headers
  xmit()          ------->   find room in the arena
  copy the frame  <-------   bpf_nic_tx_copy()
                             write descriptors
  tx_flush()      ------->   ring the doorbell  ----->  read the frame
                                                        from the arena,
                                                        send it
  NAPI            <-----------------------------------  interrupt
  poll()          ------->   read the completion
                  <-------   bpf_nic_tx_done()
  free the skb

Receive a frame:

  bpf_nic (C)                driver (BPF)               card
  -----------                ------------               ----
                                                        write the frame
                                                        to the arena
  NAPI            <-----------------------------------  interrupt
  poll()          ------->   read the descriptor
  check the length,  <----   bpf_nic_rx()
  copy or lend the frame
                             post a free buffer  ---->  can use the buffer
  pass the skb to GRO

The kernel copies a small frame into an skb. It lends a large one: the skb
has a copy of the headers, and its frags point into the arena. The driver
posts a spare buffer in place of a lent one. If the spare is still lent,
the kernel copies the frame. So a slow reader never stops a queue.

There is no page_pool, because it assumes a driver without bugs. Such a
driver has to return each page exactly once. One put too many is a use
after free, and one too few is a leak. In bpf_nic only the kernel takes and
drops references to pages. So the whole class of bugs with a wrong refcount
is gone.

The IOMMU solves another class of bugs: the driver gives a buffer back to
the kernel, but the card writes to it later. With a driver in C the buffer
can have a new owner by then, and the kernel crashes. bpf_nic holds a page
as long as the card can reach it. Late DMA lands in the arena, or is a
fault in the IOMMU.

The kernel cancels an op that loops for too long, or that touches a page of
the arena that is not allocated. When an op is cancelled or returns an
error:

  carrier off -> stop the driver -> reset the card -> start the driver

An update of the bpf_link takes the same path with a new driver. On a 400G
card under load, traffic stops for 0.8 seconds when the mlx5 driver is
updated. TCP connections survive, and there is nothing to configure again.

This is the difference to rmmod and insmod of mlx5_core. For the networking
stack the netdev never goes away:

                           rmmod + insmod       update of a driver in BPF
                           --------------       -------------------------
  netdev                   removed, new one     stays, bpf_nic owns it
  addresses, routes        gone                 stay
  qdiscs, tc, bond ports   gone                 stay
  cached routes of TCP     dead                 stay valid
  driver                   replaced             replaced, with its arena
  card                     reset                reset

The state of a TCP connection is in the socket: sequence numbers, timers and
all data that the peer has not acknowledged. The driver has none of it. The
socket finds its way out by a cached route, and that points to the netdev,
not to the driver. So for TCP an update is a short loss of packets:

  carrier off -> frames are lost -> carrier on -> TCP retransmits

Frames that were received, but not read yet, stay valid too. The skb holds
the pages of the old arena.

rmmod does not wait for the users of a netdev. It unregisters the netdev
while sockets still send through it. They have no route until user space
has configured the new netdev.

The verifier checks the new driver while the old one still runs. If the new
one does not start, the old one runs again.

Each driver is built into a binary of its own:

  bpf_nic_igb 0000:01:00.0        # take the card from the driver in C
  bpf_nic_igb.fixed 0000:01:00.0  # load the fixed driver
  bpf_nic_igb 0000:01:00.0 off    # give the card back

The driver is trusted not to be malicious. Loading one takes CAP_BPF,
CAP_PERFMON and CAP_SYS_RAWIO. Some bugs are not contained:

- A driver that drops or damages frames. The kernel does not notice.
- A driver that posts a buffer while it is lent. The card then overwrites
  payload that the stack has already checked or authenticated, and a user
  can read frames of other sockets.
- PCIe errors that the platform makes fatal.
- Bugs in bpf_nic itself, less than 2000 lines of C.

The goal is to have bpf_nic and the drivers in BPF in the tree. A driver in
the tree can also be built into vmlinux, as a light skeleton. Then no extra
tools or binaries are necessary to run it. That is a follow-up. bpf_nic
replaces no driver in C.

The series is for bpf-next, since it depends on the recent improvements of
the verifier. It will be a separate pull request in the merge window.

Questions and answers:

  Is the problem real?     In two years about 2100 fixes went into
                           drivers/net/ethernet. More than 400 of them
                           mention a crash, memory corruption or a hang.

  Does it get in the way   No. It has its own directory and its own
  of anyone?               option in Kconfig, and replaces nothing.

  Why not Rust?            It is not one or the other. Safe Rust prevents
                           most memory bugs, but a panic still takes the
                           kernel down, and Rust does not stop an endless
                           loop or a wrong DMA address. Soon Rust will
                           compile to BPF, that is work in progress. Then
                           a driver in Rust gets both.

  Why not VFIO?            It takes the card away from the stack. Here the
                           sockets, TCP and all tools stay.

  Why not reload a         After an oops a module cannot be reloaded. And
  module?                  a reload removes the netdev.

  Will vendors ship        A driver has to be GPL, the verifier refuses
  blobs?                   others.

  Will vendors leave       The ops are not UAPI. A driver out of the tree
  the tree?                can break in any release.

  Who maintains it?        I and my bots will maintain it.

  Why no page_pool?        It trusts the driver, see above.

There are two drivers. igb is the example, and runs in QEMU. mlx5 shows the
performance. Both have RSS, checksum offload, TSO and jumbo frames. bpf_nic
needs x86-64 or arm64, and an IOMMU that isolates the card and remaps
interrupts.

Native XDP, netpoll, SR-IOV, PTP, RDMA, devlink and PREEMPT_RT are not in
this series, to keep the driver minimal yet fully usable. XDP as it is now
is probably not optimal anymore. When the driver itself is BPF, we can do
better: XDP 2.0, that is integrated with the driver and has access to all
offloads of the hardware.

mlx5 has run on a VF of a BlueField-3, a 400G card on PCIe Gen5 x16. It ran
in an arm64 guest with 64K pages, with IPv6 and an MTU of 1500. Other
setups, a PF too, have run only on a software model. These numbers are from
a slightly older version, between two VFs of one card, in Gbit/s:

                                           mlx5_core    BPF
  TCP receive, 1 stream                           54     53
  TCP receive, 1 stream, hardware GRO            >70      -
  TCP receive, 1 stream, all frames copied         -     36
  TCP receive, 32 streams                        245    263
  TCP receive, 32 streams, all frames copied       -    235
  TCP send, 1 stream                              53     54
  TCP send, 32 streams                           291    290
  TCP send, 1 stream, writes of 500 bytes        8.2    6.9
  TCP both ways, writes of 3000 bytes            105     89
  UDP receive, 8 readers, UDP_GRO, 200 bytes      60     56
  UDP send, 1 flow, 200 bytes                   1.26   1.09

mlx5_core had the IOMMU in passthrough mode. Hardware GRO was off, except
in the row that names it, since the BPF driver has none. All frames are
copied when the readers are slow. To receive, the BPF driver uses no more
cycles than mlx5_core. To send bulk data, it uses 50% to 65% more, mostly
for the copy.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>

Alexei Starovoitov (12):
  net: bpf_nic: Define the interface of NIC drivers in BPF
  net: bpf_nic: Let a device reach the arena and nothing else
  net: bpf_nic: Add the netdev and the data path
  net: bpf_nic: Add the PCI driver
  net: bpf_nic: Register the struct_ops
  net: bpf_nic: Add the loader and what drivers share
  net: bpf_nic: Add a driver for igb
  selftests/bpf: Load the NIC drivers
  selftests: drv-net: Test bugs in a NIC driver in BPF
  net: bpf_nic: mlx5: Bring up the firmware
  net: bpf_nic: mlx5: Add the queues
  net: bpf_nic: mlx5: Add steering, RSS and the port

 Documentation/networking/bpf_nic.rst          |  240 ++
 Documentation/networking/index.rst            |    1 +
 MAINTAINERS                                   |   10 +
 drivers/net/Kconfig                           |    2 +
 drivers/net/Makefile                          |    1 +
 drivers/net/bpf_nic/Kconfig                   |   15 +
 drivers/net/bpf_nic/Makefile                  |    6 +
 drivers/net/bpf_nic/dma.c                     |  170 ++
 drivers/net/bpf_nic/netdev.c                  |  352 +++
 drivers/net/bpf_nic/nic.h                     |  113 +
 drivers/net/bpf_nic/ops.h                     |  154 +
 drivers/net/bpf_nic/pci.c                     |  336 +++
 drivers/net/bpf_nic/progs/Makefile            |   42 +
 drivers/net/bpf_nic/progs/driver.h            |  239 ++
 drivers/net/bpf_nic/progs/igb.bpf.c           |  564 ++++
 drivers/net/bpf_nic/progs/load.c              |  181 ++
 drivers/net/bpf_nic/progs/mlx5.bpf.c          | 2527 +++++++++++++++++
 drivers/net/bpf_nic/progs/mlx5.h              |  585 ++++
 drivers/net/bpf_nic/struct_ops.c              |  331 +++
 drivers/net/bpf_nic/txrx.c                    |  483 ++++
 tools/testing/selftests/Makefile              |    3 +-
 tools/testing/selftests/bpf/Makefile.skel     |    9 +-
 tools/testing/selftests/bpf/config.x86_64     |    2 +
 .../selftests/bpf/prog_tests/bpf_nic.c        |  100 +
 .../selftests/bpf/progs/bpf_nic_fail.c        |   46 +
 .../testing/selftests/bpf/progs/bpf_nic_igb.c |    5 +
 .../selftests/bpf/progs/bpf_nic_mlx5.c        |    5 +
 .../selftests/drivers/net/bpf_nic/Makefile    |   27 +
 .../drivers/net/bpf_nic/bad_probe.bpf.c       |    4 +
 .../selftests/drivers/net/bpf_nic/bpf_nic.sh  |  355 +++
 .../selftests/drivers/net/bpf_nic/buggy.bpf.c |  144 +
 .../selftests/drivers/net/bpf_nic/config      |   15 +
 .../selftests/drivers/net/bpf_nic/settings    |    1 +
 33 files changed, 7066 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/networking/bpf_nic.rst
 create mode 100644 drivers/net/bpf_nic/Kconfig
 create mode 100644 drivers/net/bpf_nic/Makefile
 create mode 100644 drivers/net/bpf_nic/dma.c
 create mode 100644 drivers/net/bpf_nic/netdev.c
 create mode 100644 drivers/net/bpf_nic/nic.h
 create mode 100644 drivers/net/bpf_nic/ops.h
 create mode 100644 drivers/net/bpf_nic/pci.c
 create mode 100644 drivers/net/bpf_nic/progs/Makefile
 create mode 100644 drivers/net/bpf_nic/progs/driver.h
 create mode 100644 drivers/net/bpf_nic/progs/igb.bpf.c
 create mode 100644 drivers/net/bpf_nic/progs/load.c
 create mode 100644 drivers/net/bpf_nic/progs/mlx5.bpf.c
 create mode 100644 drivers/net/bpf_nic/progs/mlx5.h
 create mode 100644 drivers/net/bpf_nic/struct_ops.c
 create mode 100644 drivers/net/bpf_nic/txrx.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/bpf_nic.c
 create mode 100644 tools/testing/selftests/bpf/progs/bpf_nic_fail.c
 create mode 100644 tools/testing/selftests/bpf/progs/bpf_nic_igb.c
 create mode 100644 tools/testing/selftests/bpf/progs/bpf_nic_mlx5.c
 create mode 100644 tools/testing/selftests/drivers/net/bpf_nic/Makefile
 create mode 100644 tools/testing/selftests/drivers/net/bpf_nic/bad_probe.bpf.c
 create mode 100755 tools/testing/selftests/drivers/net/bpf_nic/bpf_nic.sh
 create mode 100644 tools/testing/selftests/drivers/net/bpf_nic/buggy.bpf.c
 create mode 100644 tools/testing/selftests/drivers/net/bpf_nic/config
 create mode 100644 tools/testing/selftests/drivers/net/bpf_nic/settings


base-commit: a1cee05b9e57ac871fbc20ff7dfc093b22b9923f
