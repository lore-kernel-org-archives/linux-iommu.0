Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122103;
	b=mEjvHPXnzXgiEQ7AkC+FA/0BIQyrTqMp9nx6qp9bdq2Q5hJpxMu8KqksK9FIo2Rem1mw
	 oawe8l+HQF2QuJLeRzYT52Z0tRtif7yRMzxtSjCgV/DUoMjrv+RMjaEgymk5kv/FF+Kj4
	 /eVDGD1Ancy73VQhQhqdmmwAqvkN9+HHGE+3I7RPtjseyyJ1xoAZds8V1vExKe/Y92qAc
	 ZRmmE7t92GTeqYNvwhZIRJZPmjeB1nubHBsPIWvbl2mFOJIOgokiCvGuAeQ7bbV+bRFkH
	 OohVeaF4bg05B2eVHtGLC1YnHeRoO4m1SiVe/XG1CFZoKrDe9pVXzilVOVJxfV3dkSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122103;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5rQkTUYntudIGXZN4ggMXBX5wd05DvD1UQECf8OdNZI=;
	b=bDLrpaYHTxbf+MN6XGnCGXieWTkASEtsoz4ExZ1mj9ZCSB9nHU8VGpUO1SApG8jDPKqz
	 qo/0VRZ2/S64JaatQEKTV6350gsvHyj0rGSul+ignBZM3lNhsCWIPmDCoUogmh7bZHJ8k
	 c2OFJPDLsbgeX1MAF5fhrFiQXkCUC9pqeL9AiPaNdj46h0/tbQL80HH70OEx+ia0DpmiN
	 2ZHuDnnqnk2JruBTV35YkPqqfD91hsX14CTMwJK0ALSQKWm6eeTcJEOCuIHipA6PZHZTG
	 4OJf8Ek3GrgsTqWZrCrTdDX1yDkWkzAOXHcperCKSBhK7h8acp9J4GCL6kT0J9tiONQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=CMEBz+Sh;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77314606A338
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 14:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77314606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=CMEBz+Sh
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798122098; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=5rQkTUYntudIGXZN4ggMXBX5wd05DvD1UQECf8OdNZI=;
	b=CMEBz+Shw07PrRkdD8CIQZHIDtXFUYMDMhFTFFYMWx1yiTj5UgAq+Lc1A7mIW0mvy6o37WpCpxKzpr9mTnr8NpvPSYwlRdztzJadyYLo7J9hD75X9jt09Itn1zl0E8JTmMOBja7UpgSpLZ/pUwMZQNUBXY124hLVmtUshOWnF7s=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=18;SR=0;TI=SMTPD_---0XITJp87_1798122097;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XITJp87_1798122097 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 22:21:37 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: sarunkod@amd.com
Cc: bp@alien8.de,
	dave.hansen@linux.intel.com,
	guanghuifeng@linux.alibaba.com,
	hpa@zytor.com,
	iommu@lists.linux.dev,
	joro@8bytes.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mingo@redhat.com,
	pbonzini@redhat.com,
	robin.murphy@arm.com,
	seanjc@google.com,
	suravee.suthikulpanit@amd.com,
	tglx@kernel.org,
	vasant.hegde@amd.com,
	will@kernel.org,
	x86@kernel.org
Subject: [PATCH v3 2/2] KVM: SVM: Wake vCPUs with pending IRQs when the GA log overflows
Date: Thu, 24 Dec 2026 22:21:04 +0800
Message-ID: <20261224142104.411607-3-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261224142104.411607-1-guanghuifeng@linux.alibaba.com>
References: <20261224142104.411607-1-guanghuifeng@linux.alibaba.com>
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

Register the GA log overflow notifier exported by the AMD IOMMU driver
to compensate for wakeup notifications discarded on overflow, a gap
left by commit af47b0a24058 ("iommu/amd: Handle GALog overflows").  A
single delayed work item on system_dfl_long_wq coalesces overflow
bursts, and scans are rate-limited to a minimum interval of 100ms
between admissions under kvm_lock; that spacing separates scan starts,
not an end-to-end bound on wakeup latency.  The worker-owned deadline
is checked before taking kvm_lock and sampled again under the lock
before the walk; an early retry rounds its delay up to whole ticks so
it fires at or after the deadline instead of spinning below tick
granularity.

The scan walks vm_list under kvm_lock for its whole duration, with no
allocation and no VM references, and wakes vCPUs whose in-kernel LAPIC
has IRR bits set, reusing kvm_lapic_find_highest_irr(): with APICv
active irr_pending is pinned true, so the helper searches the backing
page and sees interrupts posted by hardware.  It does not filter on
blocking state or APICv activation: both checks are racy and a hard
filter could skip the wakeup this scan exists to recover.  GA log
overflows are rare, so the long lock hold is acceptable; cond_resched()
between VMs yields the CPU but not kvm_lock.

On teardown, unregister the notifier and wait for synchronize_rcu()
before cancel_delayed_work_sync() so no new work can be queued.

Fixes: af47b0a24058 ("iommu/amd: Handle GALog overflows")
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
v3:
- Reuse kvm_lapic_find_highest_irr() to detect pending IRR instead of a
  private backing-page scan; with APICv active irr_pending is pinned
  true, so the helper also sees interrupts posted by hardware.
- Round the early-retry delay up to whole ticks
  (DIV_ROUND_UP_ULL(remaining_ns, TICK_NSEC)) so the first retry fires
  at or after the deadline instead of a tick early.
- Check the worker-owned deadline before taking kvm_lock as an exact
  pre-filter (only the non-reentrant work item accesses it); the
  authoritative sample and deadline update remain under the lock.
- Send as a new thread.

v2:
- Rate-limit scan admissions under kvm_lock with a worker-owned absolute
  monotonic deadline (100 ms minimum interval); an early arrival retries
  against the same deadline instead of being pushed back by each
  notification.
- Document why blocking state and APICv activation are not hard filters.
- Simplify commit message.

 arch/x86/kvm/lapic.c    | 61 +++++++++++++++++++++++++++++++++++++++++
 arch/x86/kvm/lapic.h    |  2 ++
 arch/x86/kvm/svm/avic.c | 50 +++++++++++++++++++++++++++++++--
 3 files changed, 111 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index 884568923044..3dda05275533 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -840,6 +840,67 @@ int kvm_lapic_find_highest_irr(struct kvm_vcpu *vcpu)
 }
 EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_lapic_find_highest_irr);
 
+static void kvm_wake_vcpus_with_pending_irr(struct kvm *kvm)
+{
+	struct kvm_vcpu *vcpu;
+	unsigned long i;
+
+	/*
+	 * Reuse kvm_lapic_find_highest_irr(): with APICv active irr_pending
+	 * is pinned true (kvm_apic_update_apicv() sets it unconditionally,
+	 * and the APICv path of apic_clear_irr() never clears it), so the
+	 * helper searches the backing page and sees interrupts posted by
+	 * hardware.
+	 *
+	 * Do not filter on blocking state or APICv activation: both checks
+	 * are racy.  A vCPU can block right after the check and hardware can
+	 * set IRR right after the read.  IsRunning is already 0 (vcpu_put)
+	 * before the vCPU thread publishes its wait entry in
+	 * kvm_vcpu_block(), and errata #1235 leaves no ordering barrier
+	 * between the atomic IRR update and the IsRunning read that
+	 * discards the GA log entry, so a hard filter could skip exactly
+	 * the wakeup this scan exists to recover.  Waking a non-blocking
+	 * vCPU is a harmless no-op, so scan broadly.
+	 */
+	kvm_for_each_vcpu(i, vcpu, kvm) {
+		if (lapic_in_kernel(vcpu) &&
+		    kvm_lapic_find_highest_irr(vcpu) >= 0)
+			kvm_vcpu_wake_up(vcpu);
+	}
+}
+
+bool kvm_lapic_wake_vcpus_with_pending_irr(ktime_t *next_scan,
+					   unsigned int min_interval_ms)
+{
+	struct kvm *kvm;
+	ktime_t now;
+
+	/*
+	 * Lockless pre-filter: the deadline is owned by the non-reentrant
+	 * work item that calls this helper, so reading it before taking
+	 * kvm_lock is an exact check, not a hint.  Early retries skip the
+	 * lock entirely instead of contending on it.
+	 */
+	if (ktime_before(ktime_get(), *next_scan))
+		return false;
+
+	guard(mutex)(&kvm_lock);
+
+	/* Time scan admissions under the lock, not the worker starts. */
+	now = ktime_get();
+	if (ktime_before(now, *next_scan))
+		return false;
+
+	*next_scan = ktime_add_ms(now, min_interval_ms);
+	list_for_each_entry(kvm, &vm_list, vm_list) {
+		kvm_wake_vcpus_with_pending_irr(kvm);
+		cond_resched();	/* yields the CPU, not kvm_lock */
+	}
+
+	return true;
+}
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_lapic_wake_vcpus_with_pending_irr);
+
 static int __apic_accept_irq(struct kvm_lapic *apic, int delivery_mode,
 			     int vector, int level, int trig_mode,
 			     struct rtc_status *rtc_status);
diff --git a/arch/x86/kvm/lapic.h b/arch/x86/kvm/lapic.h
index c44764aa207f..a7026e273b32 100644
--- a/arch/x86/kvm/lapic.h
+++ b/arch/x86/kvm/lapic.h
@@ -171,6 +171,8 @@ int kvm_apic_set_base(struct kvm_vcpu *vcpu, u64 value, bool host_initiated);
 int kvm_apic_get_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s);
 int kvm_apic_set_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s);
 int kvm_lapic_find_highest_irr(struct kvm_vcpu *vcpu);
+bool kvm_lapic_wake_vcpus_with_pending_irr(ktime_t *next_scan,
+					   unsigned int min_interval_ms);
 
 u64 kvm_get_lapic_tscdeadline_msr(struct kvm_vcpu *vcpu);
 void kvm_set_lapic_tscdeadline_msr(struct kvm_vcpu *vcpu, u64 data);
diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
index 96ca39c0045f..1926134b1cac 100644
--- a/arch/x86/kvm/svm/avic.c
+++ b/arch/x86/kvm/svm/avic.c
@@ -17,9 +17,12 @@
 #include <linux/kvm_types.h>
 #include <linux/hashtable.h>
 #include <linux/amd-iommu.h>
+#include <linux/jiffies.h>
+#include <linux/ktime.h>
 #include <linux/kvm_host.h>
 #include <linux/kvm_irqfd.h>
 #include <linux/sysfs.h>
+#include <linux/workqueue.h>
 
 #include <asm/irq_remapping.h>
 #include <asm/msr.h>
@@ -279,6 +282,43 @@ static int avic_ga_log_notifier(u32 ga_tag)
 	return 0;
 }
 
+/*
+ * Minimum interval between scan admissions under kvm_lock. GA log overflows
+ * can burst, and each scan walks every VM while holding the lock.
+ */
+#define AVIC_GA_LOG_SCAN_INTERVAL_MS 100
+
+static void avic_ga_log_overflow_scan(struct work_struct *work)
+{
+	/* Only this non-reentrant work item accesses the deadline. */
+	static ktime_t next_scan;
+	unsigned long delay = 0;
+	s64 remaining_ns;
+
+	if (kvm_lapic_wake_vcpus_with_pending_irr(&next_scan,
+						  AVIC_GA_LOG_SCAN_INTERVAL_MS))
+		return;
+
+	/*
+	 * Retry at the existing deadline, even if the notifier already
+	 * queued another run while this one was in progress.  Round the
+	 * delay up to whole ticks so the retry fires at or after the
+	 * deadline instead of a tick early.
+	 */
+	remaining_ns = ktime_to_ns(ktime_sub(next_scan, ktime_get()));
+	if (remaining_ns > 0)
+		delay = max(1ULL, DIV_ROUND_UP_ULL(remaining_ns, TICK_NSEC));
+	mod_delayed_work(system_dfl_long_wq, to_delayed_work(work), delay);
+}
+
+static DECLARE_DELAYED_WORK(avic_ga_log_overflow_work,
+			    avic_ga_log_overflow_scan);
+
+static void avic_ga_log_overflow_notifier(void)
+{
+	queue_delayed_work(system_dfl_long_wq, &avic_ga_log_overflow_work, 0);
+}
+
 static int avic_get_physical_id_table_order(struct kvm *kvm)
 {
 	/* Provision for the maximum physical ID supported in x2avic mode */
@@ -1342,12 +1382,18 @@ bool __init avic_hardware_setup(void)
 		enable_ipiv = false;
 
 	amd_iommu_register_ga_log_notifier(&avic_ga_log_notifier);
+	amd_iommu_register_ga_log_overflow_notifier(avic_ga_log_overflow_notifier);
 
 	return true;
 }
 
 void avic_hardware_unsetup(void)
 {
-	if (avic)
-		amd_iommu_register_ga_log_notifier(NULL);
+	if (!avic)
+		return;
+
+	/* Stop the IRQ thread from queuing any more work before cancelling it. */
+	amd_iommu_register_ga_log_overflow_notifier(NULL);
+	cancel_delayed_work_sync(&avic_ga_log_overflow_work);
+	amd_iommu_register_ga_log_notifier(NULL);
 }
-- 
2.43.7

