Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677162;
	b=1LK3r7/QtcDOBlSiAgU0Z9VVi+xtIcfQV1MEhn7bnqzVxflUU0WCx5ZW6HbOrlPCy41J
	 q9sIJoJg6O1iiReVIz0FOy9x5/OzAgbXCQh0UHLFQn28WGgdil2Lj8Nv1oysXRn678rTG
	 GhWJ4Akrcy83Q5bInHixyAgUoq6zImQ5vQGDRLmsg+ukJ9uVNVKVuN9uDkVUGmHb3Jb2U
	 olZL6pilnxlk6+6NlRNTJhZKjt+PdgHDtVNwE9oW5mwdPupmSyvYaUmVbPeeOZrJaGzkk
	 22O7Onu5knkK039E2UkRtk2VaHdZFisD7NDlOftkVhX8G7e/jzBlQO3qEF4RtUb5Yrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fy6h0fYl3uOe+lvsql6Zkl7sMUJOFt65g4hzmY+qLJo=;
	b=Wb/3RhfBeBf0AjvNbMv6FuuEzUn0jHDpv8142a3Q16/RHJWAIoT30wQx6MwAF8rbcB9z
	 DchlGo9CJGYzOmXx/2A+j4FvZ2pqabMAV1bWgXMw0ZM5CMdwFSJG0f8BzwnpBci5QCkNE
	 wP5FuIjrR5k8sbix7gRwKDt15lMmo2xApFZdFFbth8z01lCVt2PR/y0HzKks45U2vjaq0
	 vTbn05HGeUi46Ci/XgcJvR5aATG6cbHIl3jnND76HU4oL60TNQ9KnYmdg3pZxzDb+7Mzt
	 0VCY5gQOKwocbk1qeNC6XiT9qdDDh40b0l5ovk5lOERPWVWFSxjyzZSFT15HFKKThNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OpR0NsHh;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDA9606A338
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 20:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEDA9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OpR0NsHh
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so2518188b3a.3
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 12:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677161; x=1797281961; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fy6h0fYl3uOe+lvsql6Zkl7sMUJOFt65g4hzmY+qLJo=;
        b=OpR0NsHhRs9iWISm3sM7LNBweogvh1VTWKM6kA38BzqyO4MzEa+N5PAKrsk2immoxo
         J+h6QuElelouk1wY63yYyqmEKfH2hWJEcsT1qkiKXrBBGzw0zyusJ+1ttUUjOn/WexmS
         Wlldi5DyngxDyN40C6yMNljbQGh7Of7Q+jdEoiPo8EzyMet+k1CZs2e/AMTRaF+Iavcf
         cc5SpQTt5gBEhdtDwa88AFo82YEa0b+FxM9jCowlgyuWy4HZlzXdRnwKn11n7HpZIgPh
         drH5qOF2dBaA75aOWXgOQWRpkVGUVmOLA4K1b05YJK3UNtFaIQz2q3iCwEAt2D+wUjNz
         fCHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677161; x=1797281961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fy6h0fYl3uOe+lvsql6Zkl7sMUJOFt65g4hzmY+qLJo=;
        b=NBYLV0d3FBLziirfpLR7EgTbicuSfv6KKNfJ4mJzhYjPq+xO9GYPoPCrdc4Rim3Tn9
         5HzYnKY4ZflIoisLvC0O2Fzkx+65bKOBNAAMnaiyMV4TkcUJ90ugKIA6nOY8p1PDzS8y
         mPndrdpEkNnTgEOPJPjByLnGs2qYnwGgaLd/oF3qIbEUTih4mgRn0f955BIYh/v8NYbO
         G1x8HWb8/+kQFFsXvMLKMENVJFNvofsvBRszgpsybDzN3Al6yGy9N3sYeSVoMXgUsgoY
         sH0KrbkhfkuA4s23TX1esMjNaSOhQs8W/FB93O45/qT4FXceOPQezIf3xNbasrcIHmdv
         vEcw==
X-Forwarded-Encrypted: i=1; AL+hErF4KUfzPgGctxX0PVpGzEx5XsG9OmurWnWZl7hhkPRPLCsCOZnmpanJ6rW8Q7MQRFPAjoGQJg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9AQqKAJOa8lNEDntW8w/y4xIQXqatYmImXFcMIVC25+0RoVlcQ
	mQo4wA1v7WpHrvb5joPq1SM0h8cU2T/dIxJeSshTLeHU+lKwx01Qs460
X-Gm-Gg: AZFdTZdvpFoQHlrPNZAa2y5puN6NpcahFqyHEv0BUfQ6HRwemA+Rd1CPVsfvJczNW2f
	5IdDMCjFhAXnrPGFRuT3ux+Iz/ZsEcQatxOmGva59s7FDx9Uw3kNFWdzz/vKhIocTu0nta/thNK
	avS88MO1qRMWXD2A1vKcmb09I2Oy5cZN46Q5fdpehYIL+hUrfTC0nSymBzw2q59gHezAw+kl5nO
	zdpzEjvDu3/sT2fYrv1QgQdvYgg268uelBymSghDVGV9qTQMOIMxncKxI+uQ1FRbBw1O7zjgKh7
	vnKN7rA3qH+1h8t7+m+yMSLpNLPTwM2ms6vli6EJhSEHYhhMrd/lb6qACr2I8nWqe09qwShx3y+
	n7v7cgHrQ8EYnZ4EFyxrl1lmgx3ht9VRMBmaRtKNfVA02CVLM18HWQSvhIboB6jlC8qigOtPsHX
	ezPwNDPWdPcuSdBX+3kQoDimYfJTZSZMis3qJO0U3V8uwpqq+xlQj2Dg99UT8/yiTPvB97D2rFm
	SZ29cQKOPsSzoxWhz59EezydYdjAXDWS4kmX1JWmOxT/OQtCA8cEzg2WX8zeQSNoX4jPf5+17eC
	tssuOB69dHUVLfcT8IRhhUfybEuBnCGvwgZPeHsqYHir+J8NGtHjV3xyEqJc2MzKqSccdJ03ZF2
	y11ndCCgovYCZ5T2UNwZtKvYnNE4LG+Z1xE/8P7nS9tP3d6s/ubkVjCEOYIf7vcZNc+DAYhfBxT
	4=
X-Received: by 2002:a05:6a00:1ca1:b0:8e2:4cf:d43a with SMTP id d2e1a72fcca58-8e204cfd6fcmr3971835b3a.18.1796677160856;
        Mon, 07 Dec 2026 12:59:20 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef66sm6485052b3a.10.2026.12.07.12.59.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:59:20 -0800 (PST)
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
Subject: [PATCH bpf-next 01/12] net: bpf_nic: Define the interface of NIC drivers in BPF
Date: Mon,  7 Dec 2026 20:58:47 +0000
Message-ID: <20261207205900.4033348-2-alexei.starovoitov@gmail.com>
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

A bug in a NIC driver can crash the kernel or corrupt its memory. Make the
driver a BPF program, so that most bugs stay in the driver. The kernel
restarts a driver that fails. The user can load a fixed driver while the
netdev and its sockets stay.

Split a NIC driver in two:

  bpf_nic, in C                        driver, in BPF
  -------------                        --------------
  netdev, NAPI, skbs                   rings and buffers in its arena
  PCI function, interrupts             registers of the card
  IOMMU mappings                       firmware of the card

The driver is a struct_ops:

  ops                      called when                          context
  ---                      -----------                          -------
  probe, remove            the card starts and stops            can sleep
  open, close              the netdev goes up and down          can sleep
  configure                address, MTU or filters change       can sleep
  service                  card interrupts, and once a second   can sleep
  xmit, tx_flush           the stack sends a frame              BH off
  poll, irq_enable         the card has sent or received        BH off

The ops are not UAPI. The next patches implement them. The document
describes the flow of packets, and lists the bugs that are contained and
those that are not.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 Documentation/networking/bpf_nic.rst | 236 +++++++++++++++++++++++++++
 Documentation/networking/index.rst   |   1 +
 MAINTAINERS                          |   8 +
 drivers/net/bpf_nic/ops.h            | 154 +++++++++++++++++
 4 files changed, 399 insertions(+)
 create mode 100644 Documentation/networking/bpf_nic.rst
 create mode 100644 drivers/net/bpf_nic/ops.h

diff --git a/Documentation/networking/bpf_nic.rst b/Documentation/networking/bpf_nic.rst
new file mode 100644
index 000000000000..0fe41d4e24ce
--- /dev/null
+++ b/Documentation/networking/bpf_nic.rst
@@ -0,0 +1,236 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+==================
+NIC drivers in BPF
+==================
+
+Why
+===
+
+bpf_nic makes the kernel more secure. It lets a BPF program drive a PCI network
+card, so that most bugs in the driver do not crash the kernel or corrupt its
+memory. The kernel stops a driver that fails, resets the card and starts the
+driver again. A fixed driver is loaded without a reboot. The netdev, its
+addresses and its sockets stay.
+
+=====================  ========================  ==========================
+Bug in the driver      Driver in C               Driver in BPF
+=====================  ========================  ==========================
+NULL pointer           kernel crash              driver is restarted
+write past a ring      memory corruption         stays in the arena
+use after free         memory corruption         stays in the arena
+frame length too big   memory corruption         frame is dropped
+wrong DMA address      card can overwrite        IOMMU blocks the card
+                       kernel memory
+endless loop           CPU lockup                driver is restarted
+=====================  ========================  ==========================
+
+Parts
+=====
+
+bpf_nic is C code in the kernel. It owns the skbs, the PCI function and the
+IOMMU mappings. The driver is a struct_ops in BPF: a table of functions, the
+ops, that the kernel calls. It programs the card. Its memory is a BPF arena::
+
+          sockets, TCP/IP
+                ^
+                | skbs
+                v
+    +------------------------+  ops: xmit, poll, ..  +------------------------+
+    | bpf_nic, in C          | --------------------> | NIC driver, in BPF     |
+    |                        |                       |                        |
+    | netdev, NAPI, skbs     | <-------------------- | descriptors, doorbells |
+    | PCI, interrupts, IOMMU |  kfuncs: rx, tx_copy  | setup of the card      |
+    +------------------------+                       +------------------------+
+                ^                                                ^
+                | copy or lend frames                            | load, store
+                v                                                v
+    +-------------------------------------------------------------------------+
+    | arena: rings, buffers, state of the driver                              |
+    +-------------------------------------------------------------------------+
+                ^
+                | DMA. The IOMMU maps pages of the arena and nothing else.
+                v
+              card
+
+What each side can reach:
+
+======  =============  ==============  =================
+Side    Kernel memory  Arena           Registers (BAR 0)
+======  =============  ==============  =================
+driver  read only      read and write  with kfuncs
+card    nothing        mapped pages    n/a
+======  =============  ==============  =================
+
+Flow of packets
+===============
+
+Send
+----
+
+The kernel copies a frame into the arena, and the card reads it from there::
+
+    bpf_nic (C)                driver (BPF)               card
+    -----------                ------------               ----
+    check the headers
+    xmit()          ------->   find room in the arena
+    copy the frame  <-------   bpf_nic_tx_copy()
+                               write descriptors
+    tx_flush()      ------->   ring the doorbell  ----->  read the frame from
+                                                          the arena, send it
+    NAPI            <-----------------------------------  interrupt
+    poll()          ------->   read the completion
+                    <-------   bpf_nic_tx_done()
+    free the skb
+    irq_enable()    ------->   enable the interrupt
+
+The kernel stops a tx queue before the rings of the driver can be full.
+
+Receive
+-------
+
+The card writes a frame into the arena. The kernel copies it into an skb, or
+lends it to the stack::
+
+    bpf_nic (C)                driver (BPF)               card
+    -----------                ------------               ----
+                                                          write the frame to
+                                                          the arena
+    NAPI            <-----------------------------------  interrupt
+    poll()          ------->   read the descriptor
+    check the length,  <----   bpf_nic_rx()
+    copy or lend the frame
+                               post a free buffer  ---->  can use the buffer
+    pass the skb to GRO
+    irq_enable()    ------->   enable the interrupt
+
+The stack runs after poll() has returned. There is one irq_enable() for a round
+of NAPI, when no work is left.
+
+Lent frames
+-----------
+
+A small frame is copied into an skb. A large one is lent to the stack. The skb
+gets a copy of the headers, and its frags point into the arena::
+
+       skb head                        arena
+    +-------------+            +---------+--------------------+
+    |   headers   | <-- copy --| headers |      payload       |
+    +-------------+            +---------+--------------------+
+    |   frags     | -----------------------^
+    +-------------+   each frag holds a reference to its page
+
+The buffer is busy until the stack has dropped these references. Until then the
+driver posts a spare buffer in its place. If the spare is busy too, the frame is
+copied. So a slow reader does not stop a queue, and the driver never needs more
+buffers. There is no page_pool.
+
+- One unread byte keeps a whole buffer busy. So one slow reader can make its
+  queue copy the frames of all flows. A process that has touched the buffers in
+  an mmap() of the arena can do the same.
+- truesize counts the frame, not the pages that it pins.
+- The skb has SKBFL_SHARED_FRAG, since a buggy driver can write to its frags.
+- Nothing waits for lent frames. Their pages outlive a restart, an update and
+  the netdev. So sockets can hold one set of rx buffers for each restart. No
+  cgroup is charged for these, like for the rx pages of a driver in C.
+
+Life of a driver
+================
+
+A driver always starts on a card that was just reset, with nothing mapped::
+
+    reset --> probe() --> open() --> configure() --> traffic
+      ^                                                 |
+      |                                     op fails, op is cancelled,
+      |                                     tx timeout, update
+      |                                                 |
+      +------- remove() <------- close() <--------------+
+
+An op fails if it returns anything but 0. The kernel log has the number. -125
+is ECANCELED: the op made a bad access to the arena, or looped for too long.
+Then the carrier goes off, and the kernel takes the path above. If the driver
+keeps failing, the pause between restarts doubles from 1 to 30 seconds. An
+open() that failed gets no close(), but every probe() gets a remove().
+
+An update is a restart with the new driver. The new driver has to run as many
+queues as the old one. If it does not start, the old one runs again. While the
+netdev is down, only probe() of the new driver is tried.
+
+probe() has 70 seconds, the other ops that sleep have 10. After that
+bpf_nic_sleep() returns at once and registers read as all ones.
+
+Security
+========
+
+The driver is trusted not to be malicious. Loading one takes CAP_BPF,
+CAP_PERFMON and CAP_SYS_RAWIO. bpf_nic limits the damage that driver bugs do:
+
+- The driver writes only to its arena, its maps and BAR 0 of its card. It can
+  read kernel memory.
+- The card reaches only pages of the arena. A wrong DMA address is a fault in
+  the IOMMU.
+- The kernel checks the lengths, counts and results that the driver reports.
+- A fault in the arena or an endless loop cancels the op, and the driver is
+  restarted.
+
+The design does not contain:
+
+- Frames that the driver drops or damages. An update fixes it.
+- A bad pointer into memory of the arena that is in use. It damages the state of
+  the driver, not the kernel.
+- A buffer that is written or posted while it is lent. The stack reads the same
+  memory, so payload can change after it was checked, and a socket can see the
+  frames of others.
+- PCIe errors that the platform makes fatal, and what the firmware of the card
+  lets the PCI function do.
+- A bug in bpf_nic itself.
+
+Loading a driver
+================
+
+The kernel needs CONFIG_BPF_NIC, on x86-64 or arm64. The PCI function needs:
+
+- an IOMMU group of its own, coherent DMA and remapped interrupts
+- no memory that the platform maps for it (RMRR)
+- no VFs of its own. A reset of the PF would break them. bpf_nic can run on a
+  VF.
+- ATS off. With ATS a card can bypass the page tables of the IOMMU, and an unmap
+  waits for an answer from the card.
+- MSI-X, its registers in BAR 0, and a reset method
+
+On Intel, boot with ``intel_iommu=on`` unless that is the default. Building the
+drivers needs clang 21, and the loader needs a mounted bpffs.
+
+Each driver is built into a binary of its own, which needs only libc::
+
+  make -C drivers/net/bpf_nic/progs OUTPUT=/tmp/o; cd /tmp/o
+
+  ./bpf_nic_igb 0000:01:00.0          # take the card from the driver in C
+  ./bpf_nic_igb.fixed 0000:01:00.0    # load the fixed driver
+  ./bpf_nic_igb 0000:01:00.0 off      # give the card back
+
+The loader takes the card only if the driver lists it and passes the verifier.
+If the attach then fails, the driver in C gets the card back. A card that
+bpf_nic had before stays with it until ``off``. Only an update keeps the netdev.
+The link is pinned at /sys/fs/bpf/nic-0000:01:00_0.
+
+The loader overwrites ``driver_override`` and the type of the IOMMU group, and
+``off`` sets them to their defaults. Run one loader at a time on a card.
+
+To see where poll() was cancelled::
+
+  bpftool prog tracelog stderr name igb_poll
+
+If two cards run the same driver, name the program by ``id``. If the attach or
+the update fails, the new driver is unloaded and its stderr is lost.
+
+Limitations
+===========
+
+- A frame to send is always copied, since the card reaches only the arena.
+- Every error and every update resets the card, so traffic stops for a moment.
+
+Reference
+=========
+
+.. kernel-doc:: drivers/net/bpf_nic/ops.h
diff --git a/Documentation/networking/index.rst b/Documentation/networking/index.rst
index 44a422ad3b05..476e0f71661a 100644
--- a/Documentation/networking/index.rst
+++ b/Documentation/networking/index.rst
@@ -44,6 +44,7 @@ Contents:
    arcnet
    atm
    bonding
+   bpf_nic
    cdc_mbim
    dctcp
    devmem
diff --git a/MAINTAINERS b/MAINTAINERS
index b430b29e3878..c5018e13f459 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5210,6 +5210,14 @@ F:	net/core/filter.c
 F:	net/sched/act_bpf.c
 F:	net/sched/cls_bpf.c
 
+BPF [NIC DRIVERS]
+M:	Alexei Starovoitov <ast@kernel.org>
+L:	bpf@vger.kernel.org
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/networking/bpf_nic.rst
+F:	drivers/net/bpf_nic/
+
 BPF [RINGBUF]
 M:	Andrii Nakryiko <andrii@kernel.org>
 L:	bpf@vger.kernel.org
diff --git a/drivers/net/bpf_nic/ops.h b/drivers/net/bpf_nic/ops.h
new file mode 100644
index 000000000000..e04c9dc2efa4
--- /dev/null
+++ b/drivers/net/bpf_nic/ops.h
@@ -0,0 +1,154 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * The interface between the kernel and a NIC driver that is written in BPF.
+ * Drivers include this file. It is not UAPI and can change at any time.
+ *
+ * The kernel calls the driver through struct bpf_nic_ops. The driver calls the
+ * kernel through kfuncs. All structures are read-only for the driver, so that
+ * its bugs do not corrupt the kernel.
+ */
+#ifndef _BPF_NIC_OPS_H
+#define _BPF_NIC_OPS_H
+
+#define BPF_NIC_MAX_QUEUES	32
+#define BPF_NIC_MAX_MTU		9216
+#define BPF_NIC_MAX_MC		128
+
+/*
+ * The kernel stops a tx queue when this many frames or bytes are in flight. A
+ * driver makes its tx rings large enough for that, so they are never full.
+ */
+#define BPF_NIC_TX_FRAMES	256
+#define BPF_NIC_TX_BYTES	(1024 * 1024)
+#define BPF_NIC_TX_MAX_LEN	(65 * 1024)
+#define BPF_NIC_TX_MAX_HDR	(18 + 60 + 60)	/* VLAN, IPv4 and TCP options */
+
+struct bpf_nic;
+
+/**
+ * struct bpf_nic_hw - what probe() is told about the device
+ * @dma_base: DMA address of the start of the arena, see bpf_nic_dma_map()
+ * @max_queues: the most pairs of rx and tx queues that the driver can use
+ * @node: NUMA node
+ * @vendor: PCI vendor ID
+ * @device: PCI device ID
+ */
+struct bpf_nic_hw {
+	u64 dma_base;
+	u32 max_queues;
+	int node;
+	u16 vendor;
+	u16 device;
+};
+
+/**
+ * struct bpf_nic_config - what the device has to receive, besides broadcasts
+ * @addr: its own address, in the format of ether_addr_to_u64()
+ * @mtu: the MTU
+ * @promisc: all frames
+ * @allmulti: all multicast frames
+ * @mc_count: number of entries in @mc
+ * @mc: multicast addresses
+ */
+struct bpf_nic_config {
+	u64 addr;
+	u32 mtu;
+	bool promisc;
+	bool allmulti;
+	u16 mc_count;
+	u64 mc[BPF_NIC_MAX_MC];
+};
+
+/**
+ * struct bpf_nic_tx - a frame to send
+ * @queue: the queue
+ * @len: length, at least ETH_ZLEN
+ * @l3_offset: start of the IP header
+ * @l4_offset: start of the TCP or UDP header, 0 if no checksum is needed
+ * @csum_offset: place of the checksum in that header
+ * @hdr_len: length of all headers for TSO, else 0
+ * @mss: segment size for TSO, else 0
+ *
+ * A frame that needs a checksum is TCP or UDP over IPv4 or IPv6. It has at most
+ * one VLAN tag and no extension header. The kernel has checked its headers.
+ */
+struct bpf_nic_tx {
+	u32 queue;
+	u32 len;
+	u16 l3_offset;
+	u16 l4_offset;
+	u16 csum_offset;
+	u16 hdr_len;
+	u16 mss;
+	/* private: */
+	struct sk_buff *skb;
+};
+
+/**
+ * struct bpf_nic_poll - one round of NAPI
+ * @queue: the queue
+ * @budget: how many times bpf_nic_rx() can be called
+ */
+struct bpf_nic_poll {
+	u32 queue;
+	u32 budget;
+	/* private: */
+	struct bpf_nic_queue *q;
+};
+
+/* Flags of bpf_nic_rx() */
+#define BPF_NIC_RX_ERROR	BIT(0)	/* count the frame and drop it */
+#define BPF_NIC_RX_CSUM_OK	BIT(1)	/* the TCP or UDP checksum is good */
+#define BPF_NIC_RX_HASH_L4	BIT(2)	/* the hash covers the ports */
+#define BPF_NIC_RX_LEND		BIT(3)	/* the payload may stay in the arena */
+
+/**
+ * struct bpf_nic_ops - a NIC driver
+ * @device: name of the PCI function, such as "0000:01:00.0"
+ * @probe: set up a device that was just reset, call bpf_nic_set_info()
+ * @remove: undo probe(), even if probe() failed. A reset follows.
+ * @open: start the queues. Queue n interrupts on MSI-X vector n + 1.
+ * @close: stop the queues
+ * @configure: apply the settings, after open() and whenever they change
+ * @service: runs after an interrupt on vector 0, and once a second
+ * @xmit: post a frame, see bpf_nic_tx_copy()
+ * @tx_flush: ring the doorbell for the frames that were posted, if any
+ * @poll: report frames with bpf_nic_rx() and bpf_nic_tx_done()
+ * @irq_enable: let the queue interrupt again, at once if it has work
+ *
+ * ==============  ==========================  ==============================
+ * Ops             Called from                 Context
+ * ==============  ==========================  ==============================
+ * probe           after a reset               can sleep, device lock
+ * remove          before a reset              can sleep, device lock
+ * open, close     ifup, ifdown, restart       can sleep, netdev lock
+ * configure       open, new address, MTU ...  can sleep, netdev lock
+ * service         a worker                    can sleep, netdev lock
+ * xmit, tx_flush  ndo_start_xmit              BH disabled, tx queue lock
+ * poll            NAPI                        BH disabled
+ * irq_enable      NAPI, after it is complete  BH disabled
+ * ==============  ==========================  ==============================
+ *
+ * Of the ops that can sleep, one runs at a time. The others run only between
+ * open() and close(). irq_enable() can run at the same time as the next poll().
+ *
+ * An op returns 0 or an error. After an error, or when the op was cancelled,
+ * the kernel resets the device and starts the driver again.
+ */
+struct bpf_nic_ops {
+	char device[32];
+
+	int (*probe)(struct bpf_nic *nic, const struct bpf_nic_hw *hw);
+	int (*remove)(struct bpf_nic *nic);
+	int (*open)(struct bpf_nic *nic);
+	int (*close)(struct bpf_nic *nic);
+	int (*configure)(struct bpf_nic *nic, const struct bpf_nic_config *cfg);
+	int (*service)(struct bpf_nic *nic);
+
+	int (*xmit)(struct bpf_nic *nic, struct bpf_nic_tx *tx);
+	int (*tx_flush)(struct bpf_nic *nic, u32 queue);
+	int (*poll)(struct bpf_nic *nic, struct bpf_nic_poll *poll);
+	int (*irq_enable)(struct bpf_nic *nic, u32 queue);
+};
+
+#endif /* _BPF_NIC_OPS_H */
