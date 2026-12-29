Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548819;
	b=KT9437wKa3QSe/N05kesy4LQGlO7pz8nD3j0j0rVwuUno12ONLm87eld5MZ25cdNRxm+
	 dV5Zv8DS9VuN7yxP1L/53DBvKKan3LG522Pc/INgQAySszg6Aulw5AZskhFfs+TRBmvM2
	 2PC2bxry/GeP+6B8N6QSiGfqi+AC0AhnEUcNRDFfqwfA9poLLhW0kVRscJKDE5096b2AY
	 3i8fQkvRmqAuHgoDTJWVJbK4MmFQpi4Ya2pqFC5ziF3wNCiQnAkNzwzFLX67aVPw4BA1p
	 OjvKJqZqNG+lFRHCSs8mLeCqIuBGz/ZrWEZnv1Ws4+88Wbi8gia4XNQ6VXr4Ddyo1HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548819;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=E1XqTOkV0gIsyiJ6KeWcAAYhe3mIhnvTvrXMEqDbziA=;
	b=m6ceE4lLuhATbzNorw4+7yh61gTaucTVeWsnssN6zTCE1S0nj/7PdgiiArIFzd77SoOD
	 5T0L55Yh45gvW4O4liVqQK4X5qBJfHKfpsHEazpC+mBPbb2p6XMVYy8/e5dfiDKa3vcEA
	 ungCAoTGJp3wkS/LxY9ymPs1UygemYrpT7YcbcUN5aY+kP1qGXrDUXcR86in3iqbTcIYy
	 V7pmEXXzsrtmfIvw5vd4Oy7qNvf+OZtm90SM+XFiMBBkdQaRxiuTNwyR0Op5jX7y5Mf6e
	 fpZ14ED2eyMMQ2cbIu/KY8uK9Fn9OM7heYjfOfkOThn0Qfp1LKPOAC5NIyButQ+bcNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVqHABVC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCD1606A684;
	Tue, 29 Dec 2026 12:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVqHABVC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDBA71F000DA;
	Tue, 29 Dec 2026 12:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548819;
	bh=E1XqTOkV0gIsyiJ6KeWcAAYhe3mIhnvTvrXMEqDbziA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TVqHABVCcC/1DvgSHAVasOxkOAjIQkjByRIzdGeQl4hlf6qEH4fE1Go1E0vOFF3WT
	 5FvsJbF22SVH38Eu4knMykz6qi/FM71iPatYjAAr9J24azaCMpk4JS7tB8Qd/4rZc8
	 qMBYHakQ6WQtJIoXkaYQSHXmI0onkvnNtWJOGwPHNDCLpIrAfC5SpC87f0FRD29OWT
	 vQiASYx8kF/WZUUhmaTPZlKm8z/1R6W0aytln/6GQpacmr/BhX36EuFsPJS2nYHt1F
	 YOZdLY88j3enaip95T3pW9KBHTCYKIntzbiFlDLPhfkKQnOT0q1oK0Zf3j2G7kUqaw
	 B1RFllydxd34A==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Radu Rendec <radu@rendec.net>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mina Almasry <almasrymina@google.com>,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>,
	Vasant Hegde <vasant.hegde@amd.com>,
	Ankit Soni <Ankit.Soni@amd.com>,
	Brian Norris <briannorris@chromium.org>,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	iommu@lists.linux.dev
Subject: [RFC PATCH 1/2] genirq/spurious: Credit interrupts which arrive during a thread run
Date: Tue, 29 Dec 2026 13:53:27 +0100
Message-ID: <20261229125328.27019-2-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229125328.27019-1-kaloz@kernel.org>
References: <20261229125328.27019-1-kaloz@kernel.org>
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

note_interrupt() accounts a threaded interrupt as unhandled when
threads_handled did not change until the next one. handle_edge_irq() does
not mask the line while the thread runs, so all interrupts but one during a
run are accounted as unhandled, even if it handles them. A thread returning
fewer than 100 times in 100000 interrupts can get the line disabled. A
16550 in QEMU triggers this on PREEMPT_RT.

Keep accounting these interrupts, as the thread may never return, and take
them back when it returns IRQ_HANDLED. If only IRQ_NONE was returned, they
stay accounted. Leave lines with several actions alone, because it is not
known which thread handled which interrupt.

One IRQ_HANDLED from a thread can now count for many interrupts, so a
mostly bad line can stay enabled.

Fixes: 1e77d0a1ed74 ("genirq: Sanitize spurious interrupt detection of threaded irqs")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 include/linux/irqdesc.h |  6 ++++++
 kernel/irq/irqdesc.c    |  2 ++
 kernel/irq/manage.c     | 12 ++++++++++-
 kernel/irq/spurious.c   | 47 ++++++++++++++++++++++++++++++++++++-----
 4 files changed, 61 insertions(+), 6 deletions(-)

diff --git a/include/linux/irqdesc.h b/include/linux/irqdesc.h
index 779d6023c5c2..fd1895bd1b63 100644
--- a/include/linux/irqdesc.h
+++ b/include/linux/irqdesc.h
@@ -55,6 +55,8 @@ struct irq_redirect {
  * @last_unhandled:	aging timer for unhandled count
  * @irq_count:		stats field to detect stalled irqs
  * @irqs_unhandled:	stats field for spurious unhandled interrupts
+ * @irqs_unsettled:	part of irqs_unhandled which still waits for the result
+ *			of a thread, 0 with more than one action
  * @threads_handled:	stats field for deferred spurious detection of threaded handlers
  * @threads_handled_last: comparator field for deferred spurious detection of threaded handlers
  * @lock:		locking for SMP
@@ -64,6 +66,8 @@ struct irq_redirect {
  * @pending_mask:	pending rebalanced interrupts
  * @threads_oneshot:	bitfield to handle shared oneshot threads
  * @threads_active:	number of irqaction threads currently running
+ * @threads_unhandled:	set when a threaded handler returned IRQ_NONE,
+ *			consumed by note_interrupt()
  * @wait_for_threads:	wait queue for sync_irq to wait for threaded handlers
  * @nr_actions:		number of installed actions on this descriptor
  * @no_suspend_depth:	number of irqactions on a irq descriptor with
@@ -92,6 +96,7 @@ struct irq_desc {
 	unsigned long		last_unhandled;	/* Aging timer for unhandled count */
 	unsigned int		irq_count;	/* For detecting broken IRQs */
 	unsigned int		irqs_unhandled;
+	unsigned int		irqs_unsettled;
 	atomic_t		threads_handled;
 	int			threads_handled_last;
 	raw_spinlock_t		lock;
@@ -106,6 +111,7 @@ struct irq_desc {
 #endif
 	unsigned long		threads_oneshot;
 	atomic_t		threads_active;
+	bool			threads_unhandled;
 	wait_queue_head_t       wait_for_threads;
 #ifdef CONFIG_PM_SLEEP
 	unsigned int		nr_actions;
diff --git a/kernel/irq/irqdesc.c b/kernel/irq/irqdesc.c
index 960dca673468..6d801b086e4d 100644
--- a/kernel/irq/irqdesc.c
+++ b/kernel/irq/irqdesc.c
@@ -142,6 +142,8 @@ static void desc_set_defaults(unsigned int irq, struct irq_desc *desc, int node,
 	desc->depth = 1;
 	desc->irq_count = 0;
 	desc->irqs_unhandled = 0;
+	desc->irqs_unsettled = 0;
+	desc->threads_unhandled = false;
 	desc->tot_count = 0;
 	desc->name = NULL;
 	desc->owner = owner;
diff --git a/kernel/irq/manage.c b/kernel/irq/manage.c
index ae7cb11c377b..ad4f4a591e45 100644
--- a/kernel/irq/manage.c
+++ b/kernel/irq/manage.c
@@ -1165,8 +1165,15 @@ static irqreturn_t irq_thread_fn(struct irq_desc *desc,	struct irqaction *action
 {
 	irqreturn_t ret = action->thread_fn(action->irq, action->dev_id);
 
-	if (ret == IRQ_HANDLED)
+	if (ret == IRQ_HANDLED) {
 		atomic_inc(&desc->threads_handled);
+	} else if (ret == IRQ_NONE) {
+		/*
+		 * Pairs with smp_load_acquire() in note_interrupt(). An
+		 * IRQ_HANDLED of an earlier run has to be visible first.
+		 */
+		smp_store_release(&desc->threads_unhandled, true);
+	}
 
 	irq_finalize_oneshot(desc, action);
 	return ret;
@@ -1821,6 +1828,9 @@ __setup_irq(unsigned int irq, struct irq_desc *desc, struct irqaction *new)
 	/* Reset broken irq detection when installing new handler */
 	desc->irq_count = 0;
 	desc->irqs_unhandled = 0;
+	desc->irqs_unsettled = 0;
+	/* A thread of another action can set it at any time */
+	WRITE_ONCE(desc->threads_unhandled, false);
 
 	/*
 	 * Check whether we disabled the irq via the spurious handler
diff --git a/kernel/irq/spurious.c b/kernel/irq/spurious.c
index 48d3ef35e763..6bf61681a667 100644
--- a/kernel/irq/spurious.c
+++ b/kernel/irq/spurious.c
@@ -221,7 +221,7 @@ static inline bool try_misrouted_irq(unsigned int irq, struct irq_desc *desc,
 
 void note_interrupt(struct irq_desc *desc, irqreturn_t action_ret)
 {
-	unsigned int irq;
+	unsigned int irq, unsettled = 0;
 
 	if (desc->istate & IRQS_POLL_INPROGRESS || irq_settings_is_polled(desc))
 		return;
@@ -246,6 +246,15 @@ void note_interrupt(struct irq_desc *desc, irqreturn_t action_ret)
 	 * handled an interrupt and we check whether that number
 	 * changed versus the last invocation.
 	 *
+	 * Edge type interrupts are not masked while the thread runs, so
+	 * any number of them can arrive before it returns. They are
+	 * counted as unhandled because it may never return. The part of
+	 * irqs_unhandled which still waits for a result is irqs_unsettled.
+	 * It is taken back when a thread returns IRQ_HANDLED and stays
+	 * counted for good when only IRQ_NONE was returned. With more than
+	 * one action nothing is taken back, as it is not known which
+	 * thread handled which interrupt.
+	 *
 	 * We could handle all interrupts with the delayed by one
 	 * mechanism, but for the non forced threaded case we'd just
 	 * add pointless overhead to the straight hardirq interrupts
@@ -259,6 +268,8 @@ void note_interrupt(struct irq_desc *desc, irqreturn_t action_ret)
 		 * interrupt.
 		 */
 		if (action_ret == IRQ_WAKE_THREAD) {
+			struct irqaction *action;
+			bool settled;
 			int handled;
 			/*
 			 * We use bit 31 of thread_handled_last to
@@ -272,6 +283,16 @@ void note_interrupt(struct irq_desc *desc, irqreturn_t action_ret)
 				desc->threads_handled_last |= SPURIOUS_DEFERRED;
 				return;
 			}
+			/* Pairs with smp_store_release() in irq_thread_fn() */
+			settled = smp_load_acquire(&desc->threads_unhandled);
+			if (settled)
+				WRITE_ONCE(desc->threads_unhandled, false);
+			/* Counted for good unless there is exactly one action */
+			action = READ_ONCE(desc->action);
+			if (!action || READ_ONCE(action->next)) {
+				desc->irqs_unsettled = 0;
+				settled = true;
+			}
 			/*
 			 * Check whether one of the threaded handlers
 			 * returned IRQ_HANDLED since the last
@@ -297,10 +318,15 @@ void note_interrupt(struct irq_desc *desc, irqreturn_t action_ret)
 				 * account for it.
 				 */
 				desc->threads_handled_last = handled;
+				/* Can race with the reset in __setup_irq() */
+				desc->irqs_unhandled -= min(desc->irqs_unhandled,
+							    desc->irqs_unsettled);
+				desc->irqs_unsettled = 0;
 			} else {
 				/*
 				 * None of the threaded handlers felt
-				 * responsible for the last interrupt
+				 * responsible for the last interrupt, or
+				 * they are not done with it yet.
 				 *
 				 * We keep the SPURIOUS_DEFERRED bit
 				 * set in threads_handled_last as we
@@ -308,6 +334,10 @@ void note_interrupt(struct irq_desc *desc, irqreturn_t action_ret)
 				 * interrupt as well.
 				 */
 				action_ret = IRQ_NONE;
+				if (settled)
+					desc->irqs_unsettled = 0;
+				else
+					unsettled = 1;
 			}
 		} else {
 			/*
@@ -338,18 +368,24 @@ void note_interrupt(struct irq_desc *desc, irqreturn_t action_ret)
 		 * otherwise the counter becomes a doomsday timer for otherwise
 		 * working systems
 		 */
-		if (time_after(jiffies, desc->last_unhandled + HZ/10))
+		if (time_after(jiffies, desc->last_unhandled + HZ / 10)) {
 			desc->irqs_unhandled = 1;
-		else
+			desc->irqs_unsettled = unsettled;
+		} else {
 			desc->irqs_unhandled++;
+			desc->irqs_unsettled += unsettled;
+		}
 		desc->last_unhandled = jiffies;
 	}
 
 	irq = irq_desc_get_irq(desc);
 	if (unlikely(try_misrouted_irq(irq, desc, action_ret))) {
 		int ok = misrouted_irq(irq);
-		if (action_ret == IRQ_NONE)
+		if (action_ret == IRQ_NONE) {
 			desc->irqs_unhandled -= ok;
+			if (unsettled)
+				desc->irqs_unsettled -= ok;
+		}
 	}
 
 	if (likely(!desc->irqs_unhandled))
@@ -377,6 +413,7 @@ void note_interrupt(struct irq_desc *desc, irqreturn_t action_ret)
 		mod_timer(&poll_spurious_irq_timer, jiffies + POLL_SPURIOUS_IRQ_INTERVAL);
 	}
 	desc->irqs_unhandled = 0;
+	desc->irqs_unsettled = 0;
 }
 
 bool noirqdebug __read_mostly;
-- 
2.47.3

