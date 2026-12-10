Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865692;
	b=Ymgdsb0hD1PJK4cGr9bJOCZMLtGBKNHpXzjMGUqtkQL5O/bRkDRM2vFgoHBImRLEcfIk
	 BDwFruTwLxafhyEvhaxyyrhcbhFP/fUsdlli96de9jx8O8BwN7QReAwyOF35ul5+KY3vb
	 zxAV19ptI7feG/8OdL/LNwNTcxzOy5zvZvIrVWORvPA/tH+z8DLX9vyiAhThaEXiZtgNz
	 FvAyBupBgsKp6cdOmbSiSqYjK5cA6pt/By2+gfJ4lprv884OHdxkvGiYX/vB1jxnw8vAb
	 hW0evFZeIMjVhmYHwHRa4EYPj0tePnYhSaYnCyM53FieVZZ2iO7YlqIaFjfmp0ltOLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xrA/iwmkY7fnUxNxjiwJzVF2bVUMrRKh3sjS/ZOuVCU=;
	b=n1Dn0KXlIjNHPF+A82DLR9pwnspoaMaYRvPn61t7Rqlebl+9X5oACx2xWtCQSkcJAQrj
	 BI7RDuT6gAvJ72mMpGf9Zdt9XkXeTFqoyyWrlf/AxQKaX2d/QAB1+EJvNR3TGIxHu+BSy
	 6DY7AhdysZ6J30+5sat8QG/HQIHk0+wFW8xw5Vc6ht+bArETaqgG9+UN9ABNwSjvrkreR
	 KtVu9c+KPe+1JtYxoxBB0LgRe87R+jEm9i44u6sVmzMSQkvlNJfMU2x7anpq/w8gL8a0d
	 Lxzcvxer0j3xj3SUvZqq3745ga9qI9UHezbytKC1MYeQ5YvA7eXFk6nKWFSJzN9C89A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxBCdt0D;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33935606A31A
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 01:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33935606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxBCdt0D
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so25978eec.1
        for <iommu@lists.linux.dev>; Wed, 09 Dec 2026 17:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796865691; x=1797470491; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xrA/iwmkY7fnUxNxjiwJzVF2bVUMrRKh3sjS/ZOuVCU=;
        b=MxBCdt0DwIxTDokfFWMm29C8axk6R+Is/dXtt8BNFxLpgIyMyoreKBNhOZ1wGo19Sp
         XW8WE44ga/PknYS5K1dpinHeDVFXA85hS2ZkcSCkFXEo5VTjiwDspYpk2/qWyLdTdYuG
         HxK2YA5M2hFJf/NpRQC2Wx/FBaHk/Prc/ROeMoTS3jZrBbSSR9RYs5UuMRtnmMxIl7ME
         Bjf/Z0wV5IyEmW3vhBFPcb78OmAUB9s1+kXNA05SbXcPaXRWUQg6Of1m+HpFYtMS0po1
         8QB8gTUaarU9m7gHuCOWsPpVoxOL6d3TdjrFEP/pHvI2/3pUAXOgxyqWk3x+CR0s8M6G
         3v+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796865691; x=1797470491;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xrA/iwmkY7fnUxNxjiwJzVF2bVUMrRKh3sjS/ZOuVCU=;
        b=ZYiXNeLbFwO9meBBB54rWgvnQeLTCgDbBf00ENCYkUzhdORuGTsxJKHR3KA/rs731a
         R5bite/xxVGdUSHC7m0E2H6XK5XnxE8SqW0Zra8CqYjZ4mZyM7UArV+OUhOiqwPtkpj6
         aXDTOzBw+uSsDnBd1zN85ehgK+8j4m9w337AA8PcBJjBoEqv3eWbA1jqk/eQNCQ6lyyh
         MCRVHB9dL7tqLPEYlQUDZyE6+is/m3ZhylrRNlJlp0/3uMovqXeAYCEto8fIBdWbOWq6
         J45czpjhXFBnRWqIEdjzzudB7XtCRiH19MSGa7hek17iXbsnkavJ6TpoTQm+a0vV2XtM
         Gqvg==
X-Forwarded-Encrypted: i=1; AL+hErGPfxguq2ilfHXa1CSgazHlbL6xYBfFKoG2SdJSkAJPfZJNlXlNiuVhOY79b17XNpYpwSRdNQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF0OB89HHu55qrovqpFZi5mCFf2Y76jqxkLmFeUYbh8QZ6fXc0u
	5SyecgQxNxi+/Pdgzhnv/J5jdiBFt32LQoKziEJUZAwPPHFS/Ix8Z17x
X-Gm-Gg: AZFdTZfCPQIDpz+1wssf4WaQeT7S9/fkl/S5O3zfDFAR2GFCBvYzRZ77TatlWvIhNT4
	dleSfawHk2Sw+3ln4bqMpftlRzRDHCwi7hOFkPWCISKzTsWEDmf7LAF2rSlrZdff6dgDYgCNZ5O
	jiYQrirmYbsIhemtsp59hD7aOfeDHIVnLrWhUlpU//UtB5ws5eTLDUZkA56+ZffDGiKNXFz7WOq
	fdJ+oJtpOQaCTJzrs5bKaS/JyMqe99cQYpyKGGRyfiX6AZzmzyO70wN+ovXB2GSr861RxQuHl0P
	uynloyyDu3r5Ou1SIoG/SqAQCoEj6to9nMRaaKNK2a0/FM60zhv5TedFopEKuM9Ufbfx1xhQtBN
	Ooj3QI4JRybyFzvu2gFlnW6UShwJTTth0MZpvMJKJCJXpCvxgPkXdPpzwJMqW8Bu3KTJPmCUyrE
	e14G1pqomdrAlOXy0CJNhfADOucKxaufK0xi7k5wvZBp2kdfbS5dGEmx7ikVo61sXz+URpRIF2g
	HugB4PZPz7+D5OsM/uWuqjKcn3uZZPYADV8vOPf5Q2gJFfybcjH5GzlaF6p14DJkBUe46hBjfW6
	Lejj/+0XCmCBFi17o0dmdQ==
X-Received: by 2002:a05:7300:c9a:b0:389:c2f3:b1c1 with SMTP id 5a478bee46e88-389c2f3b45cmr4696655eec.7.1796865691169;
        Wed, 09 Dec 2026 17:21:31 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:6e::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm26941102eec.3.2026.12.09.17.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:21:30 -0800 (PST)
Date: Wed, 9 Dec 2026 17:18:35 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, linux-pci@vger.kernel.org, 
	iommu@lists.linux.dev, torvalds@linux-foundation.org, gregkh@linuxfoundation.org, 
	kuba@kernel.org, bhelgaas@google.com, robin.murphy@arm.com, saeedm@nvidia.com, 
	leonro@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
Message-ID: <axn5Wgokoc6j5mRg@devvm16445.scu0.facebook.com>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>

On 12/07, Alexei Starovoitov wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> The goal is a more secure kernel. Most bugs in a NIC driver should no
> longer crash the kernel or corrupt its memory.

Do we have any examples of serious security issues in the drivers
themselves? AFAICT most of the recent issues were up the stack?
Any plans on taking a look at the other subsystems that deal with untrusted
inputs, like file systems? (basically wondering why start with the nics)

> bpf_nic is sched_ext for NIC drivers. It is less than 2000 lines of C, it
> is off by default, and it does not change the stack.

This might be a good excuse to work on netdevs in rust? Then even bpf_nic
parts can be positioned as hardened vs "unsafe c".
We'd need somebody on netdev side to review (I can volunteer) and the
buyout from the maintainers ofc.

> A NIC driver handles input from the network and from the card. A driver in
> C can write to all kernel memory. One wrong pointer in it is a crash or a
> security hole. A BPF program cannot write to kernel memory. It keeps its
> rings and buffers in a BPF arena. So make the driver a BPF program:
> 
>   bug in the driver        driver in C              driver in BPF
>   -----------------        -----------              -------------
>   NULL pointer             kernel crash             driver is restarted
>   write past a ring        memory corruption        stays in the arena
>   use after free           memory corruption        stays in the arena
>   frame length too big     memory corruption        frame is dropped
>   wrong DMA address        card can overwrite       IOMMU blocks the card
>                            kernel memory
>   DMA to a buffer that     card can overwrite       IOMMU blocks the card,
>   the kernel has freed     kernel memory            or it hits the arena
>   wrong page refcount      memory corruption        driver has no refcounts
>   endless loop             CPU lockup               driver is restarted
>   ----------------------------------------------------------------------
>   after the bug            reboot                   load the fixed driver,
>                                                     sockets stay open
> 
> The kernel keeps the netdev, the skbs, PCI and the IOMMU. The driver
> programs the card:
> 
>         sockets, TCP/IP
>               ^
>               | skbs
>               v
>   +-----------------------+  ops: xmit, poll, ..  +-----------------------+
>   | bpf_nic, in C         | --------------------> | NIC driver, in BPF    |
>   |                       |                       |                       |
>   | netdev, NAPI, skbs    | <-------------------- | descriptors, doorbells|
>   | PCI, interrupts, IOMMU|  kfuncs: rx, tx_copy  | setup of the card     |
>   +-----------------------+                       +-----------------------+
>               ^                                               ^
>               | copy or lend frames                           | load, store
>               v                                               v
>   +-----------------------------------------------------------------------+
>   | arena: rings, buffers, state of the driver                            |
>   +-----------------------------------------------------------------------+
>               ^
>               | DMA. The IOMMU maps pages of the arena and nothing else.
>               v
>             card
> 
> What each side can reach:
> 
>             kernel memory    arena              registers (BAR 0)
>   driver    read only        read and write     with kfuncs
>   card      nothing          mapped pages       -
> 
> Send a frame:
> 
>   bpf_nic (C)                driver (BPF)               card
>   -----------                ------------               ----
>   check the headers
>   xmit()          ------->   find room in the arena
>   copy the frame  <-------   bpf_nic_tx_copy()
>                              write descriptors
>   tx_flush()      ------->   ring the doorbell  ----->  read the frame
>                                                         from the arena,
>                                                         send it
>   NAPI            <-----------------------------------  interrupt
>   poll()          ------->   read the completion
>                   <-------   bpf_nic_tx_done()
>   free the skb
> 
> Receive a frame:
> 
>   bpf_nic (C)                driver (BPF)               card
>   -----------                ------------               ----
>                                                         write the frame
>                                                         to the arena
>   NAPI            <-----------------------------------  interrupt
>   poll()          ------->   read the descriptor
>   check the length,  <----   bpf_nic_rx()
>   copy or lend the frame
>                              post a free buffer  ---->  can use the buffer
>   pass the skb to GRO
> 
> The kernel copies a small frame into an skb. It lends a large one: the skb
> has a copy of the headers, and its frags point into the arena. The driver
> posts a spare buffer in place of a lent one. If the spare is still lent,
> the kernel copies the frame. So a slow reader never stops a queue.
> 
> There is no page_pool, because it assumes a driver without bugs. Such a
> driver has to return each page exactly once. One put too many is a use
> after free, and one too few is a leak. In bpf_nic only the kernel takes and
> drops references to pages. So the whole class of bugs with a wrong refcount
> is gone.
> 
> The IOMMU solves another class of bugs: the driver gives a buffer back to
> the kernel, but the card writes to it later. With a driver in C the buffer
> can have a new owner by then, and the kernel crashes. bpf_nic holds a page
> as long as the card can reach it. Late DMA lands in the arena, or is a
> fault in the IOMMU.
> 
> The kernel cancels an op that loops for too long, or that touches a page of
> the arena that is not allocated. When an op is cancelled or returns an
> error:
> 
>   carrier off -> stop the driver -> reset the card -> start the driver
> 
> An update of the bpf_link takes the same path with a new driver. On a 400G
> card under load, traffic stops for 0.8 seconds when the mlx5 driver is
> updated. TCP connections survive, and there is nothing to configure again.
> 
> This is the difference to rmmod and insmod of mlx5_core. For the networking
> stack the netdev never goes away:
> 
>                            rmmod + insmod       update of a driver in BPF
>                            --------------       -------------------------
>   netdev                   removed, new one     stays, bpf_nic owns it
>   addresses, routes        gone                 stay
>   qdiscs, tc, bond ports   gone                 stay
>   cached routes of TCP     dead                 stay valid
>   driver                   replaced             replaced, with its arena
>   card                     reset                reset
> 
> The state of a TCP connection is in the socket: sequence numbers, timers and
> all data that the peer has not acknowledged. The driver has none of it. The
> socket finds its way out by a cached route, and that points to the netdev,
> not to the driver. So for TCP an update is a short loss of packets:
> 
>   carrier off -> frames are lost -> carrier on -> TCP retransmits
> 
> Frames that were received, but not read yet, stay valid too. The skb holds
> the pages of the old arena.
> 
> rmmod does not wait for the users of a netdev. It unregisters the netdev
> while sockets still send through it. They have no route until user space
> has configured the new netdev.
> 
> The verifier checks the new driver while the old one still runs. If the new
> one does not start, the old one runs again.
> 
> Each driver is built into a binary of its own:
> 
>   bpf_nic_igb 0000:01:00.0        # take the card from the driver in C
>   bpf_nic_igb.fixed 0000:01:00.0  # load the fixed driver
>   bpf_nic_igb 0000:01:00.0 off    # give the card back
> 
> The driver is trusted not to be malicious. Loading one takes CAP_BPF,
> CAP_PERFMON and CAP_SYS_RAWIO. Some bugs are not contained:
> 
> - A driver that drops or damages frames. The kernel does not notice.
> - A driver that posts a buffer while it is lent. The card then overwrites
>   payload that the stack has already checked or authenticated, and a user
>   can read frames of other sockets.
> - PCIe errors that the platform makes fatal.
> - Bugs in bpf_nic itself, less than 2000 lines of C.

[..]

> The goal is to have bpf_nic and the drivers in BPF in the tree. A driver in
> the tree can also be built into vmlinux, as a light skeleton. Then no extra
> tools or binaries are necessary to run it. That is a follow-up. bpf_nic
> replaces no driver in C.

Why do we want the drivers in the tree? If we can give the environment
that's hard/impossible to screw up, maybe that's a good excuse for us
to not spend time reviewing driver changes? The distros can package the
drivers for a seamless user experience.

> It will be a separate pull request in the merge window.

Btw, Kuba is on pto for a couple more weeks in case you're looking for
his input (I see him explicitly on CC).

Would be nice to also get a sense on where this is going long term:
- What are the plans for full feature parity?
- Is bpf_nic the new meta in driver development?
- Should we encourage new driver submissions to go that way?
- Are we gonna rewrite the existing ones on top of bpf_nic?

(I'm on pto myself, haven't looked closely at the code)
