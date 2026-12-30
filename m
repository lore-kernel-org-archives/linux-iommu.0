Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598404;
	b=5RhRIaXIh94Gh8DDiN4qPOkFOTEUgVYPzogQMi3XntA457We+xKGX+2uFmERHSDGJXkZ
	 4+TxUyKIFgdW58SMAON2sD1XbK3DfBYkE6hb3gwF4W1Haq4nwW1n5QUAOKJOMhXTmJ34L
	 ZoRQzp3RlyVaF8zJmW9oRYzVy9PggfYKXjRj10ricd5i34gma4QnT2g8jeeqYNH4dDPTW
	 DLYK/Eg987LgeMJ6fOXThMj+doxUd/oFySXmdAU9Bovodrd2H9z6kz4JHpNPon88hahA0
	 IUaqGgy1n+gyuEw3BG/kdEPzrp2ns7Sp7N9NOtIz2XWkz7SRQwRTqYuljy6qNeFA/JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RJmnR7JkegW/7SBj5PB1B1uevnrponGkXTOAL2zeY6w=;
	b=xEwV0tqXmZXQMf4Bl96aK1eG2wAR93qvh0P/LaYzE2++Z+8c/f7cv+2GqcqHbUVzesDZ
	 gVqs+Dn23Eg/MT4oDJhT0gMxN3fe6iXz/M/Wtv281GSW+QVj4EgxD1xGzit+qZ1gPRdOe
	 UUW0MnUvjpcFb6bij/EhDzgaVtcsqQUeQi9dC5Vhye9Kq+gDSordtiVoFWuYyUZDGdzLo
	 Z1ouW7aP3WUSrPRbtblz6CijyyYRlUQcuJFUPRx/Hf/pUeWagWJN2tRWcsJUb2eSlZOrQ
	 6STL5EiCWiTYQK8O/z5odsjylksRYsVU1kXeUiUojfB27f5n2hmgNIm9ZMpnLYoqGxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Ed+IiBXI;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9606D606A31F
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 02:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9606D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Ed+IiBXI
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa699ce1cso11401319eec.1
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 18:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798598403; x=1799203203; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJmnR7JkegW/7SBj5PB1B1uevnrponGkXTOAL2zeY6w=;
        b=Ed+IiBXIqj3uqK81fHNvTDSGBjD1VUW1ku7ddyHY31lRhm5T6G+nXk/rnYv8ZWtm6f
         7Lw6AEelhHHJKjgtNFS1EjeH31NiomCAxSzGVgV7nzWRXYTaL/IgTu98rEQdQqyzeijN
         awksuqjQp9KwZx/C+gZzaK69uB4JCu/CWSe68YWpGgaZ0kRjpFdwPIidKjSNEQ3U1E6D
         mwKSP8HYaeYUis659RM53OFDzGtXbD8VBv4g9hpLg/UsedDYENqL1+g8wQRic//4JySk
         pSmn29A3kBg1BNbsBsJMVu+RJeLF7ZwVIKb2niJHnimpzBk9knMej/cvWED5Q6ewPcWc
         WlJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798598403; x=1799203203;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJmnR7JkegW/7SBj5PB1B1uevnrponGkXTOAL2zeY6w=;
        b=ogCPJMD7sNipR5i5Mx1a+u4VG8vhA2FnHJhsPGr/mGvE9YgPj8nDWxd96MtBcnHZAM
         Sot3+8Ymg60edjlDdOmM8pxg+5BXb8L0YGAtXaJS9Pnpul9Ywokg+yeuuGHa3Gr6bmLO
         cZgglmMXHuhQmfwJfAvP+RykRR8YSCO2f7l5LU5Gd+3JTfyptAg5CcVCw5Ice05V2wAQ
         VJnWgBguW+EFkXHBfepb25tjJmilfP1QdJbPRIQVGh0FSi+V0JwNVS1XKKPH3iKBYMaD
         /9jMm9D/UUdC4vmS8PdPJXZ9QL4MxA+DL3yJLrTAB5HaH6zs/wBv1clQcYbPTiSiUYEx
         Dgug==
X-Forwarded-Encrypted: i=1; AL+hErEBdzbiVctb21y4GsIM3m+bmJawmhtm1EpSByO1PDMVS8AvRQolQZHMYDK4t5gNuKiTt8Y9oQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGDKgIBgoUi7j+QS786UQaMcevkvCdX68B54p4DjgY5+Aame5QC
	vmEdeU03js8/xzlN71SKjPuSk9KGeqRcuQ9/C8EF5WkzKzT/DHGn6jemrFs+cK5MBkw=
X-Gm-Gg: AZFdTZfiho/GMTYqYsolUrVZhs55h3tC25funI0WR6L062sy7J4NPicw1O4uJimHzJU
	bqJUnUXMTjELlbjucwex0z5uI+dfQ5S1Z90pnDtiVG8OtvsN2G6ik3Im2NMKWw70CHL7PD+gKMD
	M1H9gRvuG1yfcDi9PlmDsj4G3hFLthAmpKP06a/br9iy+eBkzTxwkJr/Uwb6kKJ3ag/3cKc0UVV
	NYO7fLKLc4ysjdsA61P6lXn3qhcdzLmV2ZV5D+wfqjVez3tNNrC3+xRfZpHX9EPN1/Yx14Wbkob
	Y4eGiVqnc3A1U8PyYM+s21YteLaYF5mMBIchZ9pgCX+zvgCo019x5hXMBK3NVXuAymUVx2qpDAq
	SUJZQpltPJgd9TS1BR0yJU5hzhbZHNP/u2+EqDfOLQXz2EXQjV7sBJ42X1pQyzSlYQDTZacPxkI
	TEmfwnZbQOHjBiDPmIjJHdCu8QF+D/DGLw/JE33rmtvmID5dQkR7JVqNqNx96IZL/ubZpKGOU6S
	8v0ySyuqJo9CK63NSQ+GJoVIciCbAG/3hxpBesk/KFIM70FPlv2AKDH9htfPrapcIRm/wX+7blw
	RLXUL423PGtIoEoiG/VNcBNiWqXqHINSvELYNcK+4w19K49z9xnEaW/NBIq4Ra0=
X-Received: by 2002:a05:701b:4651:20b0:1c5:ee0e:cf12 with SMTP id a92af1059eb24-1c9b78e390emr24667264c88.24.1798598402541;
        Tue, 29 Dec 2026 18:40:02 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm92239778c88.15.2026.12.29.18.40.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:40:02 -0800 (PST)
From: Zong Li <zong.li@sifive.com>
To: tomasz.jeznach@linux.dev,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	mark.rutland@arm.com,
	andrew.jones@oss.qualcomm.com,
	guoren@kernel.org,
	david.laight.linux@gmail.com,
	zhangzhanpeng.jasper@bytedance.com,
	yang.yicong@picoheart.com,
	nutty.liu@hotmail.com,
	iommu@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Cc: Zong Li <zong.li@sifive.com>
Subject: [PATCH v20 0/2] RISC-V IOMMU HPM support
Date: Tue, 29 Dec 2026 18:39:56 -0800
Message-ID: <20261230023959.2339566-1-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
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

This series implements support for the RISC-V IOMMU hardware performance
monitor.

The RISC-V IOMMU PMU driver is implemented as an auxiliary device driver
created by the parent RISC-V IOMMU driver. Therefore, the child driver
can obtain resources and information from the parent device, such as
the MMIO base address and IRQ number.

Changed in v19:
- Stop all events from the .shutdown callback and keep them stopped.
  Without CONFIG_HOTPLUG_CPU and CONFIG_KEXEC_CORE, perf core leaves
  them active and they could still access the registers
- Reject events requesting a branch stack
- Document the remaining window between perf_event_open() and CPU offline
All of the above reported by sashiko-bot.

Changed in v18:
- Update on_cpu before migrating the perf context
- Use a per-CPU irq_work, so that a work never runs on two CPUs at once
- Add a .shutdown callback to the PMU driver (hardening)
- Quiesce the HPM counters and clear ipsr.pmip on every IOMMU probe
All of the above reported by sashiko-bot.

Changed in v17:
- Rebased onto v7.4
- Request the PMU interrupt with IRQF_NO_THREAD
- Select AUXILIARY_BUS from RISCV_IOMMU_PMU
- Defer the overflow update to the CPU the event was added on rather than
  on_cpu
- Fall back to the closest online CPU when irq_set_affinity() fails
  (e.g. !CONFIG_SMP), and avoid rescanning CPUs on every online callback
- Inhibit the counter while reprogramming it on overflow
- Fix counts lost by ->stop() without PERF_EF_UPDATE
- Skip ->read() when no counter is assigned or the count is up to date
- Clear stale overflow pending bits in ->start() and ->del()
- Reset counters, OF bits and ipsr.pmip on probe and on teardown
- Reject config bit 63, and hardware without IOCOUNTINH.CY
- Initialise on_cpu before requesting the irq and read it with READ_ONCE()
- Fix IDA id leak when the HPM auxiliary device cannot be created
- Quiesce the HPM counters and clear ipsr.pmip in riscv_iommu_disable()
All of the above reported by sashiko-bot unless stated otherwise.

Changed in v16:
- Rebased onto v7.4-rc7
- Add irq_work mechanism for IRQCHIP_MOVE_DEFERRED

Changed in v15:
- Rebasd onto v7.3-rc6
- Use devm_add_action() instead of devm_add_action_or_reset() for pmu
  unregister. Reported by sashiko-bot
- Move local64_set() before riscv_iommu_pmu_set_counter() in
  set_period(). Reported by sashiko-bot

Changed in v14:
- Rebased onto v7.3-rc5
- Support sparse counters and the different width of each counter
- Accecpt custom event ranges
- Verify IDT supported in event
- Add warning message if riscv_iommu_hpm_enable is failure
- Remove raw_spin_lock for ->read() flow

Changed in v13:
- Reorder the registration of cpuhp action

Changed in v12:
- Rebased onto v7.3-rc4
- Add raw_spin_trylock_irqsave for ->read() flow

Changed in v11:
- Rebased onto v7.3-rc3
- Add riscv_iommu_hpm_disaable to destroy aux dev before MSI is freed
- Fix CPU hotplug race risks reported by sashiko-bot as follows
- Re-validate pre_count after reading hw counter
- Move hwc-state into atomic critical section (pmu->lock)

Changed in v10:
- Optimize hi-lo-hi by do while for hypervisor case
- Add raw spinlock for cpu hotplug race and IRQCHIP_MOVE_DEFERRED
- Remove irq work mechanism for IRQCHIP_MOVE_DEFERRED

Changed in v9:
- Clear PMIP in irq handler on wrong CPU for re-triggering IRQ
- Add a lock in offline_cpu to avoid cpu hotplug race condition

Changed in v8:
- Rebased onto v7.3-rc2
- Add irq work mechanism for IRQCHIP_MOVE_DEFERRED case
- Filter multiple cycle event case

Changed in v7:
- Rebased onto the v7.3-rc1
- Remove raw spinlock
- Check CPU matching at the beginning of irq handler
- Add PERF_HES_STOPPED check before overflow handling

Changed in v6:
- Rebased onto the latest v7.3-rc
- Use sysfs_emit instead of cpumap_print_to_pagebuf
- Set up on_cpu and irq affinity by cpuhp callbacks
- Change type of on_cpu from unsigned int to int
- Reject filter operands of cycle event in event_init
- Check return value of counter number and  masks in probe
- Add raw spinlock for race condition (third commit)

Changed in v5:
- Pick up suggestions from sashiko-bot as follows
- Fix event group validation for sw event
- Bind IRQ to aux PMU dev instead of parent IOMMU dev
- Clear OF bit when event is NULL
- Improve hi-lo-hi patten
- Add back IRQF_SHARED flag due to mismatch
- Manage cpuhp and pmu register by devre

Changed in v4:
- Rebased onto v7.3-rc
- Use is_sampling_event() instead of accessing vairable directly
- Rename the matching name from "iommu.pmu" to "riscv-iommu.pmu"
- Change the naming of PMU device for avoid ":" in PCIe case
- Add suppress_bind_attrs attribute
- Remove IRQF_SHARED flag
- Set irq affinity to local CPU of IOMMU
- Allocate ID by IDA for auxiliary device
- Pick up suggestions from sashiko-bot

Changed in v3:
- Rebased onto v7.2-rc3
- Use hi_lo_writeq/readq to access register
- Pick comments from sashiko-bot as follows
- Set IRQ CPU affinity
- Remove IRQF_ONESHOT flag when request irq
- Adjust cycle event check by checking event_id field only
- Fix bug for group events verificaiton
- Fix KASAN issue about casting 32-bit variable to unsigned long pointer
- Clear IPSR pending bit before starting counter
- Clear OF bit in event selector register in irq handler
- Release irq by devm instead of explicit free_irq

Changed in v2:
- Rebased onto v7.2-rc1
- Use hi-lo-hi mechanism to read counter.
  Suggested by Guo Ren and David Laight

Changed in v1:
- Rebased onto v6.19-rc8
- Pick all suggestions and feedbacks from v1 series
- Add cpu hotplug implementation to avoid race enablement
- Move PMU-related definition from header to c file
- Change PMU driver to auxiliary device driver

Changed in RFC:
- Rebase onto v6.13-rc7
- Clear interrupt pending before handling interrupt
- Fix the counter value issue caused by OF bit in the cycle counter.
- Invoke riscv_iommu_hpm_disable() instead of riscv_iommu_pmu_uninit()
  in riscv_iommu_remove()

Zong Li (2):
  drivers/perf: riscv-iommu: add risc-v iommu pmu driver
  iommu/riscv: create a auxiliary device for HPM

 drivers/iommu/riscv/Kconfig      |    1 +
 drivers/iommu/riscv/iommu-bits.h |   63 +-
 drivers/iommu/riscv/iommu.c      |   80 ++
 drivers/iommu/riscv/iommu.h      |    4 +
 drivers/perf/Kconfig             |   13 +
 drivers/perf/Makefile            |    1 +
 drivers/perf/riscv_iommu_pmu.c   | 1400 ++++++++++++++++++++++++++++++
 7 files changed, 1504 insertions(+), 58 deletions(-)
 create mode 100644 drivers/perf/riscv_iommu_pmu.c

-- 
2.43.7

