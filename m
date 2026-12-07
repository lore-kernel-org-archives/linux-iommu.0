Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677204;
	b=kOb+8OI8L5tBOGIPUQSWeygHfHMCQl6l4LoX24+7Hu9pVTJ5GyUBuKvTwXqwCOBCt2dG
	 epZd0yirjDlq+xuEVgqKdFv+8FukWABTTCfz9MbpZhz7hbb+XorhsnRsmIcKetBMTfLWN
	 1M4EMDOIztEJJ9oEc2HgAIGV1wdIgYhydiTzK0YvEJctbQuw6s70sHUXC8qwChYbkKy3N
	 YLT4a6rQXWkA+8+7dNaFLQkWa85pBJWPhK+kkJrkow3zmiRwsuqlI33iO2JXuWzpxPJfZ
	 c0juHL1C9BgQWNV/XGwGF4/JC1rvhAKx8Nl4zn0U2bHfwteLJc1ZPdSaMRJWu+3uDOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jrY2ZTh1lmW9q2CoObGhNeGlDajOp3zm2G8bhJ0WdLo=;
	b=XiPd48smQKzDia8eV310W8YShLwjpgjn1hLYtYCZ8SptpuPQzqNOus6rCDjfrzsmEyIu
	 OPWKalNzi1AWeRkmXZaH8Z5rk6om2bwMFAdm3QjWDA1S1V+xAiycxYai2kFBfDIjD9VDv
	 qK/bH0/BBT4IWOQCxn4idKvNUvkraWQJZk7vTbI8IYRthE7SgwqsznTpRR4IdvMK5GVJr
	 GyreQYcGZYfPNczmTiRlKmfhlSG93GczY6zqy3cFsNDTzWmOW/Mme0HegchbxJrXmKuLd
	 Ga7r6Lev7ULjL95qCYI2WsfXuLik0rDHcE5c8BbK0VQIiLtApQSL04T4KAwXmD2PirQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCaal73F;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C24606A31D
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 21:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C24606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCaal73F
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso2334265a91.2
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 13:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677203; x=1797282003; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jrY2ZTh1lmW9q2CoObGhNeGlDajOp3zm2G8bhJ0WdLo=;
        b=CCaal73FI1JneTj3f4A5fUkHeiFhAiHUujY9LBHXLPkLsxgRPBdwIxWRf7k/m7AaTp
         pFXAalAS+fWRsYfMBTTfejBLyBnIJs/EFDCVT5XR5kQvD0TgfdjrZcQSZWloikaoyLR8
         xpvpndkjK/rtSaQHMHuVx0g0fCx4nf2cgLCfaqKiwRJT79jkUtRf7/cCwcPmFJiVw/SI
         F6LV4uFHpRrSn8WLh3SVHUpwqPbLsJo9dWfbihx+v/2ndc3n3WfDazQ/ajHlCQApxv5j
         7f6FRYNqx889QDOfjVofSSoOWVf1/RoT5Bq0/bUc07AMVafU/wvKJXRBAkak7xOKFoIt
         VXYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677203; x=1797282003;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jrY2ZTh1lmW9q2CoObGhNeGlDajOp3zm2G8bhJ0WdLo=;
        b=GRi8uIwFSfnsdQb7318RonQszojqG/7sgPuH0jGqWoU13RUQCFZlBQCKeMUMZkuM65
         JV+eH2aWPQ6ypHmQOE/L9goxxvApVHL0EKLmMaSLotJfT6x1td96UBhvOzO8qOqAztW0
         M1Sv6IYTacKTnueW1ZdrxLhF2WSNfco3fA8W6GYJvZvr5JTQ7MLnTvhMe+wJBzUzHqrz
         8NJcAOzLe0sBGw17GYBnPjPhZPH3fRcZNo6t6FEmvexO/j928kcnaaTtQUYLtlukTwHs
         xY37z9apAJlENXzemJAODVJuawE2j+FlhJ0kPs3ItSvvhugHOGDxgaJZNxnv7Qjb+3Hg
         1juA==
X-Forwarded-Encrypted: i=1; AL+hErFelGLxSit75HPJr5gLUwZgM1mDtxFT9FwJXB+VwRyBiMNa8CyTmJeCrba51PRiWdFZAkie7Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHMymGE3UmjsXN/Z7/d4twd0tEFeMsThsHh9Xrrcg0yQ1X7Mjho
	CjW5GDlohjTk7u5mDEE2jA76zc7jI+3xTSQly4N1d8I6YVQUZvJvzGV6
X-Gm-Gg: AZFdTZe5TZy0meWSWFoNFDNBgrOZExfTvWWMD1xsf5leiYSkITa8gQh1+Okl6BJiFHm
	30YkJiCzEM8Cl6Eyr6Y53xDx1G13cZt+ggCBeCWcrUZ9F1ZF7SlNICjzXWzh7m5uJfP5SPq9NmB
	SYXvYqPwD5xLQesHRW08+qcCSPakDzwfiq8WxfTSNHmUsrU+xIUKdQVwJsEX9wrlHmvEdZ4InGk
	fw8JSgIPIwS/dARyodzYdsiQstb3W6MJzElc8GoQ+UaKcHKCyD6M019qWDBaMBrFQCumsDKulZe
	lCQ35unbsuKvUx6ssN2jv5BClp9NFV+D9wqdaXmA+UuSZcie1ruv5TsruDaQ5mb5tmvuWLUr8eg
	DLHyeuUygj1EDSWjMqMQY1xtraPIeabctrQlezmFFnV/jIVVKt8RkpjlU74Kk/reK3OnI3nnA2Q
	ttv63eFPjPWl56TaWjM5Ox/pj5eAwNWoJ6f5bSit4CKj9+RrSjoGsHoeVZ5B4IvKVHPiicImX+U
	pKsqMhJv9rkdPH27/lSu5XYsie90qbMjN09jTtO28RkmpkkUpcfvaJo+gS2mFSUPMQTA+FFjbPn
	itRjbXv8xtxBY2F/dHGV3Pa2poq9AHFdEGvzaCnxJaAbOAI41vV93/4uPO26tAwnE8y7Z3oVY2L
	2RHhXwENDPWhVi7tckevD/fgxfboVFcdaGd3KWZ+6GG51BugnYKpHaiI/xaVgExgMN9NWjxqpY0
	lzTpxQfjffxMfvL8coHR0=
X-Received: by 2002:a17:90b:580b:b0:3b4:1934:721a with SMTP id 98e67ed59e1d1-3b5e069afa9mr11081823a91.60.1796677203276;
        Mon, 07 Dec 2026 13:00:03 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdf185bsm797704a91.16.2026.12.07.13.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:00:02 -0800 (PST)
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
Subject: [PATCH bpf-next 08/12] selftests/bpf: Load the NIC drivers
Date: Mon,  7 Dec 2026 20:58:54 +0000
Message-ID: <20261207205900.4033348-9-alexei.starovoitov@gmail.com>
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

A change to the verifier or to clang must not break the NIC drivers. Load
igb.bpf.c in test_progs. It needs no card: the attach has to fail with
-ENODEV.

Check that the verifier rejects:

  op         what it does
  --         ------------
  xmit()     sleeps
  poll()     reads a register, which can be slow
  poll()     writes to its argument
  poll()     passes its stack as a frame

The drivers need clang 21 and -mcpu=v4, so only test_progs-cpuv4 runs the
test.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 MAINTAINERS                                   |  1 +
 tools/testing/selftests/bpf/Makefile.skel     |  9 +-
 tools/testing/selftests/bpf/config.x86_64     |  2 +
 .../selftests/bpf/prog_tests/bpf_nic.c        | 98 +++++++++++++++++++
 .../selftests/bpf/progs/bpf_nic_fail.c        | 46 +++++++++
 .../testing/selftests/bpf/progs/bpf_nic_igb.c |  5 +
 6 files changed, 160 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/bpf_nic.c
 create mode 100644 tools/testing/selftests/bpf/progs/bpf_nic_fail.c
 create mode 100644 tools/testing/selftests/bpf/progs/bpf_nic_igb.c

diff --git a/MAINTAINERS b/MAINTAINERS
index c5018e13f459..6ce4be7da3d0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5217,6 +5217,7 @@ L:	netdev@vger.kernel.org
 S:	Maintained
 F:	Documentation/networking/bpf_nic.rst
 F:	drivers/net/bpf_nic/
+F:	tools/testing/selftests/bpf/*/bpf_nic*
 
 BPF [RINGBUF]
 M:	Andrii Nakryiko <andrii@kernel.org>
diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/selftests/bpf/Makefile.skel
index 84f12e9a008f..c3186d9c8b98 100644
--- a/tools/testing/selftests/bpf/Makefile.skel
+++ b/tools/testing/selftests/bpf/Makefile.skel
@@ -21,7 +21,7 @@ BPF_SRCS := $(notdir $(wildcard progs/*.c))
 BPF_OBJS := $(patsubst %.c,$(RDIR)/%.bpf.o,$(BPF_SRCS))
 
 SKEL_BLACKLIST := btf__% test_pinning_invalid.c test_sk_assign.c	\
-		  arena_data_ptrs_fail.c
+		  arena_data_ptrs_fail.c bpf_nic_%
 
 LINKED_SKELS := test_static_linked.skel.h linked_funcs.skel.h		\
 		linked_vars.skel.h linked_maps.skel.h linked_arena.skel.h \
@@ -87,6 +87,13 @@ progs/btf_dump_test_case_packing.c-bpf_gcc-CFLAGS := -Wno-error
 progs/btf_dump_test_case_padding.c-bpf_gcc-CFLAGS := -Wno-error
 progs/btf_dump_test_case_syntax.c-bpf_gcc-CFLAGS := -Wno-error
 
+# These include the NIC drivers, which include headers of the drivers in C
+NIC_DIR := $(TOOLSDIR)/../drivers/net/bpf_nic
+NIC_OBJS := $(filter $(RDIR)/bpf_nic_%,$(BPF_OBJS))
+$(NIC_OBJS): $(wildcard $(NIC_DIR)/ops.h $(NIC_DIR)/progs/*.[ch])
+$(NIC_OBJS): BPF_CFLAGS += -fno-builtin -fno-jump-tables -Wno-gnu	\
+			   -iquote $(NIC_DIR)/.. -iquote $(TOOLSDIR)/../include
+
 cmd_bpf_compile = $(BPF_CC) $(BPF_CFLAGS) $(BPF_SYS_INCLUDES) $(BPF_DEFINES) \
 	$($<-CFLAGS) $($<-$(FLAVOR)-CFLAGS) $(BPF_CC_FLAGS) -c $< -o $@ $(call skip_on_fail,BPF)
 
diff --git a/tools/testing/selftests/bpf/config.x86_64 b/tools/testing/selftests/bpf/config.x86_64
index 523e0d29bbd4..94fb9c2620fa 100644
--- a/tools/testing/selftests/bpf/config.x86_64
+++ b/tools/testing/selftests/bpf/config.x86_64
@@ -17,6 +17,7 @@ CONFIG_BLK_DEV_THROTTLING=y
 CONFIG_BONDING=y
 CONFIG_BOOTTIME_TRACING=y
 CONFIG_BPF_JIT_ALWAYS_ON=y
+CONFIG_BPF_NIC=y
 CONFIG_BPF_PRELOAD=y
 CONFIG_BPF_PRELOAD_UMD=y
 CONFIG_BSD_DISKLABEL=y
@@ -102,6 +103,7 @@ CONFIG_HWPOISON_INJECT=y
 CONFIG_HZ_1000=y
 CONFIG_INET=y
 CONFIG_INPUT_EVDEV=y
+CONFIG_INTEL_IOMMU=y
 CONFIG_INTEL_POWERCLAMP=y
 CONFIG_IP_ADVANCED_ROUTER=y
 CONFIG_IP_MROUTE=y
diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_nic.c b/tools/testing/selftests/bpf/prog_tests/bpf_nic.c
new file mode 100644
index 000000000000..1e6d6414fbeb
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/bpf_nic.c
@@ -0,0 +1,98 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test NIC drivers in BPF without a device: the verifier accepts the drivers
+ * and refuses bad ops. The tests that need a device are in
+ * selftests/drivers/net/bpf_nic.
+ */
+#include <test_progs.h>
+#include <bpf/btf.h>
+
+static const struct {
+	const char *map;
+	const char *msg;
+} refusals[] = {
+	{ "sleepable_xmit",	"attach to unsupported member xmit" },
+	{ "read_in_poll",	"to call sleepable kfunc bpf_nic_read32" },
+	{ "store_to_budget",	"only read is supported" },
+	{ "rx_from_stack",	"R2 type=fp expected=arena" },
+};
+
+static void refuse(const char *name, const char *msg)
+{
+	LIBBPF_OPTS(bpf_object_open_opts, opts);
+	struct bpf_object *obj;
+	char log[16384] = "";
+	struct bpf_map *map;
+
+	opts.kernel_log_buf = log;
+	opts.kernel_log_size = sizeof(log);
+	obj = bpf_object__open_file("bpf_nic_fail.bpf.o", &opts);
+	if (!ASSERT_OK_PTR(obj, "open"))
+		return;
+	map = bpf_object__find_map_by_name(obj, name);
+	if (!ASSERT_OK_PTR(map, "map"))
+		goto out;
+
+	bpf_map__set_autocreate(map, true);
+	ASSERT_ERR(bpf_object__load(obj), "load");
+	ASSERT_HAS_SUBSTR(log, msg, "log");
+out:
+	bpf_object__close(obj);
+}
+
+static void load_driver(const char *file)
+{
+	struct bpf_object *obj;
+	struct bpf_link *link;
+	struct bpf_map *map;
+
+	obj = bpf_object__open(file);
+	if (!ASSERT_OK_PTR(obj, "open"))
+		return;
+	map = bpf_object__find_map_by_name(obj, "driver");
+	if (!ASSERT_OK_PTR(map, "map"))
+		goto out;
+
+	/* Set bpf_nic_ops.device, the first member, so that attach fails */
+	sprintf(bpf_map__initial_value(map, NULL), "no such device");
+	if (!ASSERT_OK(bpf_object__load(obj), "load"))
+		goto out;
+
+	link = bpf_map__attach_struct_ops(map);
+	ASSERT_EQ(libbpf_get_error(link), -ENODEV, "attach");
+	bpf_link__destroy(link);
+out:
+	bpf_object__close(obj);
+}
+
+static bool supported(void)
+{
+	struct bpf_object *obj = bpf_object__open("bpf_nic_fail.bpf.o");
+	struct btf *btf = btf__load_vmlinux_btf();
+	bool ret;
+
+	/* The objects are empty unless a recent clang built them for cpu v4 */
+	ret = ASSERT_OK_PTR(obj, "open") && ASSERT_OK_PTR(btf, "btf") &&
+	      bpf_object__next_program(obj, NULL) &&
+	      btf__find_by_name_kind(btf, "bpf_nic_ops", BTF_KIND_STRUCT) > 0;
+	btf__free(btf);
+	bpf_object__close(obj);
+	return ret;
+}
+
+void test_bpf_nic(void)
+{
+	int i;
+
+	if (!supported()) {
+		test__skip();
+		return;
+	}
+
+	if (test__start_subtest("igb"))
+		load_driver("bpf_nic_igb.bpf.o");
+
+	for (i = 0; i < ARRAY_SIZE(refusals); i++)
+		if (test__start_subtest(refusals[i].map))
+			refuse(refusals[i].map, refusals[i].msg);
+}
diff --git a/tools/testing/selftests/bpf/progs/bpf_nic_fail.c b/tools/testing/selftests/bpf/progs/bpf_nic_fail.c
new file mode 100644
index 000000000000..2eafe8c69cae
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/bpf_nic_fail.c
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Ops that the verifier has to refuse. The test creates one map at a time. */
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) && \
+	defined(__BPF_FEATURE_LOAD_ACQ_STORE_REL)
+#include "bpf_nic/progs/driver.h"
+
+SEC("struct_ops.s")
+int BPF_PROG(xmit_sleeps, struct bpf_nic *nic, struct bpf_nic_tx *tx)
+{
+	return 0;
+}
+
+SEC("?.struct_ops.link")
+struct bpf_nic_ops sleepable_xmit = { .xmit = (void *)xmit_sleeps };
+
+SEC("struct_ops")
+int BPF_PROG(poll_reads, struct bpf_nic *nic, struct bpf_nic_poll *poll)
+{
+	return bpf_nic_read32(nic, 0);
+}
+
+SEC("?.struct_ops.link")
+struct bpf_nic_ops read_in_poll = { .poll = (void *)poll_reads };
+
+SEC("struct_ops")
+int BPF_PROG(poll_stores, struct bpf_nic *nic, struct bpf_nic_poll *poll)
+{
+	poll->budget = 1000;
+	return 0;
+}
+
+SEC("?.struct_ops.link")
+struct bpf_nic_ops store_to_budget = { .poll = (void *)poll_stores };
+
+SEC("struct_ops")
+int BPF_PROG(poll_stack, struct bpf_nic *nic, struct bpf_nic_poll *poll)
+{
+	u8 frame[ETH_ZLEN] = {};
+
+	bpf_nic_rx(poll, (void __arena *)(long)frame, sizeof(frame), 0, 0);
+	return 0;
+}
+
+SEC("?.struct_ops.link")
+struct bpf_nic_ops rx_from_stack = { .poll = (void *)poll_stack };
+#endif
diff --git a/tools/testing/selftests/bpf/progs/bpf_nic_igb.c b/tools/testing/selftests/bpf/progs/bpf_nic_igb.c
new file mode 100644
index 000000000000..2f070060a315
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/bpf_nic_igb.c
@@ -0,0 +1,5 @@
+// SPDX-License-Identifier: GPL-2.0
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) && \
+	defined(__BPF_FEATURE_LOAD_ACQ_STORE_REL)
+#include "bpf_nic/progs/igb.bpf.c"
+#endif
