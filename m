Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701697;
	b=etI8xulh64Fg7ErObIu5hRbF27bloaCWSSr3z3znKThc5jg8bSUJOw7vZSRNr5flSOVQ
	 BFJXvJ+SnLSWOFl4z3sBrSNTzOAWV1x5QJOVNf9Dg5ljvX6WfWtELca2OaLraqeBvjgcN
	 xFNje+2xaKedIfsA6nkUGecXRHlE5QY7pGZAJvtUBn7pyB3VjFmd7SB4MJ2TOeFTdXFs4
	 DPgM5lHhL/E8CKEk4RZKMV5QZ8UZSk8OXdwFYY4IP8yTKDjorUl6zdwAuWxIp1yyu18Ho
	 bhf35fhFy5GgY0FXanAG5NAaPrjgv8634k2z1RUCJJgYrlSO6tB/VG0tOwdzs3r08dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pSX1o+zzg5TLYKpEsPZgSTD/WULuQFxheEdMnJaHetM=;
	b=jKCA7dTHxDGVhsQLnZCWkAJ3P5sQ5L4zbIkVPud1G7sAZEoTxp1vmiNdVM/g1L6f9VqI
	 Qv6U54KXU5zeDXSjZSlrutSgfT0fOIiuvKE4WT6DWSqwupuKwJBNTPc5y+Bscg+U1fJSC
	 cfKJZjspLBZC1cM9C4K5BnuHBNlDolqsb0CflePR83epn59Ezltx+3VrL1zu7af34yNAz
	 Es+v+rzfqdUFsW8VHSrvTipxrBaQkycQ8ArZDaW8iQJlyfp9DRGHeCkm9eA8tvpMkp+5h
	 W9n0JAWsZrM2Qi6SLjOnTAqubrwGvqyEKd6ZsWkCqpwPP8To+brXfER6YHBzixNPEAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Oomhs9ls;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84FE606A683
	for <iommu@lists.linux.dev>; Thu, 31 Dec 2026 07:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E84FE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Oomhs9ls
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d387cb0a3so3821154eec.1
        for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 23:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798701695; x=1799306495; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pSX1o+zzg5TLYKpEsPZgSTD/WULuQFxheEdMnJaHetM=;
        b=Oomhs9lsefWsd9qGl0VaPoX/qflLTKrRfKvBVzXg7/7l7UDkSIhZ4fOqXtQsU1a8Zy
         5+23aWKTaqDBrpRuVoYQsrhrSYmMvm8L88Fw6JUCpJku7nN3EQvRFUdfVB6w/epGjEIL
         5sT/Su641dzhqaCPhEdVzZBMZ1alMDVhzOTuw8p4TBEQtMDz3jBmmWfuZ6Jgv3+4yS5y
         GWvB4zdgrpMOeQwl8t2y/xS4gW7JAMXvBeRpUJ545Hv8GNKdLbESG285p5EZJ/ElPQ/b
         OdYtR3Dbq50LnL4WPr0YZCOW7Y/633474edIaSOZnP/IjMH4V4eoMTIPzfnJMceKzXiq
         lq/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798701695; x=1799306495;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pSX1o+zzg5TLYKpEsPZgSTD/WULuQFxheEdMnJaHetM=;
        b=hSuBj8nAJRyRBBsWzNfrt5ogsnw/51d8BoB55hoacsuPh/hTBOMYGYm2Hugg8Jh747
         jCQ5nMj9LIa/8K0gtJwNFb7pN87gWHfNdMZssxst/uyisgPfOA1Vt3ccQzVgj0xYNr1K
         jAUj1K1L8h6BV1V3oM3wQlzBGHJ17020WO49n27wEq5Imxbtwy7hIpg9unM4+i1pH6Ry
         ELKWGOHCLxaojRJtcd/hFlfu/5keUmg1S0/QEYAEQnN9VZMQtWnePvgC4h6npvAZ9cUq
         NnmrD1KGnWhtCDze4qhOSmuEUO/myCsvcOQDVwv2NGyJere3Q5Nb+WaeYGyTIP87c6tX
         ouFA==
X-Forwarded-Encrypted: i=1; AL+hErFHckkyCTEW2fPVZsTjt9/1xHYTKX4sJA2U+pAO/RCBWfOGs7bS6FssbvX3J2F3bnDPXmedfg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHUgLB+YJGI/Lr8F/7e2S5ILOaYVUpryNjts6DW0ofRaZK9dKBb
	KFE6vYfOyWKclRNytPnRWPKwFds3V4Qze8yglMyLPGjCU7SzWNBuySXg5AFSdeQqYzg=
X-Gm-Gg: AZFdTZdUtVmVXeTTJ4PsYj+eCVGTRa44U8libJciQ6LFkEKaWmvVtI90sWMcXa3dYCv
	oL4zzn2G8ikhXdy4aE11gll4It3rrdGrCKfrSRMo9Hqk8EmmRr6z26FfI6UzMwkF2qFxKRQWrgm
	ltmZCGZCSSsLnm8597at0sLyYmj3IQo5tPDhRZuyX0vcVzG/UmX4T/Xc/IRRKLGzrhdDaVygude
	5HV7w31R6b2n7VrRnkw2sU7pBZ8zT0deX0hS3akQ3fzKD9wvOZYeJK3RkUDrNPkUNWcJiDt8vwW
	SYUqUDeJOUraIdWhroNUS1kqeWusoC7eIB68HcGBZedSZGiTHmKS4bII+dhBgLJCM4SCw81rS+L
	4tvRKmohctlegeKtDtqwwdzbYK1bcVTnHLF90/148yVef49vzc/vx1ZCSA+Wkq/I/IQNlz1qYEs
	eUxBwcX4PPsJiFnmMA+07cbiH++PyKjRzXKKAnAzaJtirDhAMcQdytO5hBnzRc8KRmeFB4CgAbj
	o4cn99Lv9rd+BQLEMh3dU00fu4PC/LPTFtxYG3zWVK1oapfAjf6iNz8mRcdPIar10SMEb9hpYLO
	NBr3nvgoAzFGjPWnyP3MbGL/NoJixq+gseESnD4lqIQoY/OpQQFIfQgvjATi6zU=
X-Received: by 2002:a05:7301:4206:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-38ad4b287d2mr32444454eec.15.1798701694851;
        Wed, 30 Dec 2026 23:21:34 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm58938324eec.9.2026.12.30.23.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:21:34 -0800 (PST)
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
Subject: [PATCH v21 0/2] RISC-V IOMMU HPM support
Date: Wed, 30 Dec 2026 23:21:28 -0800
Message-ID: <20261231072132.3408333-1-zong.li@sifive.com>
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

Changed in v20:
- Pick one online CPU and set the interrupt affinity once, instead of
  trying every online CPU, which was quadratic. Reported by sashiko-bot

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
 drivers/perf/riscv_iommu_pmu.c   | 1402 ++++++++++++++++++++++++++++++
 7 files changed, 1506 insertions(+), 58 deletions(-)
 create mode 100644 drivers/perf/riscv_iommu_pmu.c

-- 
2.43.7

