Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211033;
	b=W9PtiyuCj7mypHJxq1d784moB9xx0eJ6rsjgXqbImzEi0YtFfnI03RyzQri8CSsik1th
	 3d6iqqGI7dpyVmL4JwOC1CtEke+04RANEZgm+I8p3L1FLOo9pKU5hE/xZ0IQzdHKHWLEn
	 SqDHgk3xAAPv+AHGqxQchCgAjYCcG9o0U12iEEbqsx3OniWFn0vKL5TuE1ccl+0JJ2L3H
	 q5wL9Xt2xqURfDlp5IIKpdt18vs7ff7XHBGKWO3lPZvjDwNXnzrAd3zNJL/Bh6BTmoujL
	 H7K5AzFBWbDP6yTkNyOfIBWSEUXfRDDMavfv0ezTscX7armBF6r1n8OPQTMMJzSE+ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=aYfmUiCmJiLlZg5cFWerBlnjd0yJ2rFQiXmfTvmy9aA=;
	b=D9ZT5fmlWEskLNuaojcCOCCUhS8mU6wTOVdTTHNrL163orZvVjqFjL68R1WeItre/x1j
	 x2g/TrUN19sK3gMcEPQ6cgcWZJW4W5k0EGmZ9LAqHwkx1NDg51fS0H5LsWpWtHE+Z8TQF
	 W48CUIfwZ4UfHccF8o6UKP5xTak0efJf+m4VcTpzcaMwdfR+FBxHzoRgbj5xrI6Y/ylVV
	 7zVYh6mCmQx5InQhqnOS4lPUDECVEkSG2UglzxotV3F8hHsXkJDbQ1/f9ifwwCM5p1l1v
	 TTshKPzUaJ3ejb3T19qQq5Az9yIakm6WoVMfBIbpG3+XrR6aG8Yzr4W8b7cEteqtvow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kHnfqU4s;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 325BC606A7D1
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 01:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 325BC606A7D1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kHnfqU4s
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57e3f40cc16so2007384b6e.3
        for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 17:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797211032; x=1797815832; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aYfmUiCmJiLlZg5cFWerBlnjd0yJ2rFQiXmfTvmy9aA=;
        b=kHnfqU4s18TLiVJkhFmTBqFB+UPzsOoz27N53105oiUHajOBrze3jRo5GsiaGUw4RL
         HpYoE2aVqIZrkVbAq79ampxKIVUc6v/6PhEBROohYen86eMJZpCusSFfz63u5SVNj824
         NON54O2dzOzRiWRHDiEszAXzMgX/LqLH0tfgWzN8cOnHo+rYdXwaKPFBDegIvNu83X26
         IjrAQG2+T1VNozpjRF84rDUsudz/PpcA9o2KZFyx2g9ZI1pD6d4Pgjwzpdr1X7DKRlg3
         LawAJTBPNFik1/w0HZ2Ew/ylQ/F2Cbc4aFMCXsUfDHwzSmQ8nCBVGnuGb6oN9+xBZNrq
         4gXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211032; x=1797815832;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aYfmUiCmJiLlZg5cFWerBlnjd0yJ2rFQiXmfTvmy9aA=;
        b=1M984MiqgPwRsSr6vVH+DYmQjoegwHyfrRldPvEUaAdznTcrTHm8PvMd6lFGiR6qN3
         4cT1X6BeSPOI7ZVlyx+5pmFMfwO4NIK0iMD1swOWFsbRn1CiQlqHCnTgEnokPAIHbhuH
         mLoAZSTmmTqv0tztu+WXaU2kJ/FWdN4Scm6FiwqHerYP5rCgB5oN/E/eeyDHRaUWrl8g
         exJoOuNC78TI8cMDn9fOI1om76I37KCIPyd+pSylK5AR1Q4lIqY4qoymXBQeRiXQBiry
         0+V12vVK/PxE6DLeoOaGxJMZNPLLAY+iGs6YjBpyeXHlhRXJs+4nQ+hfAzEftlcABgfq
         JrLQ==
X-Forwarded-Encrypted: i=1; AL+hErEoxRj7e8GZVzEjbpHNe7A3EFzN+7CICEJLxW8uJDUk7DRcJCNMVAyUn2Oyb/YR/JgMgti2ow==@lists.linux.dev
X-Gm-Message-State: APuU4Z8gxQ50CPf1dfXZjUFQEvwrr+oncVaVas4ukgBDYEiFRB86OQpI
	4gkukrElo5e7v3aeqEWFtdPN4OAkaFWktWA73zUBHh3mZx0zAYS+54vpUMbLetKrdEshCApk81T
	Kqv7S1zZYTluTxg==
X-Received: from ilbcq4.prod.google.com ([2002:a05:6e02:3a04:b0:53c:4ee7:975a])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:201b:b0:6f5:a96d:cbb with SMTP id 006d021491bc7-71c5fbfb8cemr5423099eaf.45.1797211031988;
 Sun, 13 Dec 2026 17:17:11 -0800 (PST)
Date: Mon, 14 Dec 2026 01:16:48 +0000
In-Reply-To: <20261214011648.1324877-1-skhawaja@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214011648.1324877-1-skhawaja@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214011648.1324877-19-skhawaja@google.com>
Subject: [PATCH v9 18/18] iommufd/selftest: Add test to verify iommufd preservation
From: Samiullah Khawaja <skhawaja@google.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	David Woodhouse <dwmw2@infradead.org>
Cc: Samiullah Khawaja <skhawaja@google.com>, YiFei Zhu <zhuyifei@google.com>, 
	Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>, 
	Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	David Matlack <dmatlack@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Pranjal Shrivastava <praan@google.com>, Vipin Sharma <vipinsh@google.com>, Ankit Soni <Ankit.Soni@amd.com>, 
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Content-Type: text/plain; charset="UTF-8"

Test iommufd preservation by setting up an iommufd with a HWPT and
preserving it across live update. The test takes the VFIO cdev path of a
device bound to the vfio-pci driver, binds it to the iommufd and attaches
it to the HWPT that is marked for preservation. It also checks that the
iommufd can't be preserved without its memfd or with hole-punched pages.

Add IOMMU_TEST_OP_LIVEUPDATE_PRESERVE_DEV to preserve the device, since
the vfio cdev preservation is not available yet.

On restore, the test verifies that the restored device can't be bound to
a new iommufd, that the iommufd can't be retrieved, as the iommufd
restore is not supported yet, and that the LUO session finish fails.

Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
Signed-off-by: YiFei Zhu <zhuyifei@google.com>
---
 drivers/iommu/iommufd/device.c                |  53 ++--
 drivers/iommu/iommufd/iommufd_private.h       |   1 +
 drivers/iommu/iommufd/iommufd_test.h          |   1 +
 drivers/iommu/iommufd/selftest.c              |  29 ++
 tools/testing/selftests/iommu/.gitignore      |   2 +
 tools/testing/selftests/iommu/Makefile        |  21 ++
 .../iommu/iommufd_liveupdate_kexec_test.c     | 292 ++++++++++++++++++
 7 files changed, 380 insertions(+), 19 deletions(-)
 create mode 100644 tools/testing/selftests/iommu/iommufd_liveupdate_kexec_test.c

diff --git a/drivers/iommu/iommufd/device.c b/drivers/iommu/iommufd/device.c
index aaee26cbf5c8..3b55eab997b5 100644
--- a/drivers/iommu/iommufd/device.c
+++ b/drivers/iommu/iommufd/device.c
@@ -1845,20 +1845,8 @@ static bool iommufd_device_has_pasid_attachments(struct iommufd_device *idev)
 			     XA_PRESENT) != NULL;
 }
 
-/**
- * iommufd_device_preserve() - Preserve an iommufd device across live update
- * @s: Live update session
- * @idev: Target iommufd device
- * @iommufd_tokenp: Pointer to store outgoing iommufd token
- *
- * Context: Called from a live update preserve callback with the session mutex
- * held.
- *
- * Return: 0 on success, or negative error code.
- */
-int iommufd_device_preserve(struct liveupdate_session *s,
-			    struct iommufd_device *idev,
-			    u64 *iommufd_tokenp)
+/* Preserve @idev using @token as its DMA owner token. */
+int __iommufd_device_preserve(struct iommufd_device *idev, u64 token)
 {
 	struct iommufd_hwpt_paging *hwpt_paging;
 	struct iommufd_hw_pagetable *hwpt;
@@ -1902,10 +1890,6 @@ int iommufd_device_preserve(struct liveupdate_session *s,
 	}
 
 	hwpt_paging = to_hwpt_paging(hwpt);
-	ret = liveupdate_get_token_outgoing(s, idev->ictx->file, iommufd_tokenp);
-	if (ret)
-		goto out;
-
 	if (!hwpt_paging->liveupdate_preserved) {
 		ret = -EINVAL;
 		goto out;
@@ -1913,7 +1897,7 @@ int iommufd_device_preserve(struct liveupdate_session *s,
 
 	ret = iommu_preserve_device(hwpt_paging->common.domain,
 				    idev->dev,
-				    *iommufd_tokenp);
+				    token);
 
 	if (!ret)
 		WRITE_ONCE(idev->liveupdate_preserved, true);
@@ -1921,6 +1905,37 @@ int iommufd_device_preserve(struct liveupdate_session *s,
 	mutex_unlock(&igroup->lock);
 	return ret;
 }
+
+/**
+ * iommufd_device_preserve() - Preserve an iommufd device across live update
+ * @s: Live update session
+ * @idev: Target iommufd device
+ * @iommufd_tokenp: Pointer to store outgoing iommufd token
+ *
+ * Context: Called from a live update preserve callback with the session mutex
+ * held.
+ *
+ * Return: 0 on success, or negative error code.
+ */
+int iommufd_device_preserve(struct liveupdate_session *s,
+			    struct iommufd_device *idev,
+			    u64 *iommufd_tokenp)
+{
+	int ret;
+
+	if (!idev)
+		return -EINVAL;
+
+	/*
+	 * The iommufd must be preserved in the same session, which also makes
+	 * sure its HWPT preservation is done before the device is preserved.
+	 */
+	ret = liveupdate_get_token_outgoing(s, idev->ictx->file, iommufd_tokenp);
+	if (ret)
+		return ret;
+
+	return __iommufd_device_preserve(idev, *iommufd_tokenp);
+}
 EXPORT_SYMBOL_NS_GPL(iommufd_device_preserve, "IOMMUFD");
 
 /**
diff --git a/drivers/iommu/iommufd/iommufd_private.h b/drivers/iommu/iommufd/iommufd_private.h
index 59dc7f23fbc9..417809c9d900 100644
--- a/drivers/iommu/iommufd/iommufd_private.h
+++ b/drivers/iommu/iommufd/iommufd_private.h
@@ -761,6 +761,7 @@ void iommufd_liveupdate_unregister(void);
 
 int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd);
 void iommufd_device_unpreserve_locked(struct iommufd_device *idev);
+int __iommufd_device_preserve(struct iommufd_device *idev, u64 token);
 #else
 static inline int iommufd_liveupdate_register(void)
 {
diff --git a/drivers/iommu/iommufd/iommufd_test.h b/drivers/iommu/iommufd/iommufd_test.h
index 52b78cbcc920..2f68abe52bfe 100644
--- a/drivers/iommu/iommufd/iommufd_test.h
+++ b/drivers/iommu/iommufd/iommufd_test.h
@@ -31,6 +31,7 @@ enum {
 	IOMMU_TEST_OP_PASID_CHECK_HWPT,
 	IOMMU_TEST_OP_DMABUF_GET,
 	IOMMU_TEST_OP_DMABUF_REVOKE,
+	IOMMU_TEST_OP_LIVEUPDATE_PRESERVE_DEV,
 };
 
 enum {
diff --git a/drivers/iommu/iommufd/selftest.c b/drivers/iommu/iommufd/selftest.c
index 8a89b2c1bef2..bf160f0fda8b 100644
--- a/drivers/iommu/iommufd/selftest.c
+++ b/drivers/iommu/iommufd/selftest.c
@@ -2117,6 +2117,33 @@ static int iommufd_test_dmabuf_revoke(struct iommufd_ucmd *ucmd, int fd,
 	return rc;
 }
 
+/*
+ * Preserve the IOMMU state of a device bound to this iommufd, as a vfio cdev
+ * preserved in the same live update session would. The iommufd must already
+ * be preserved, so the HWPT of the device is preserved.
+ */
+static int iommufd_test_liveupdate_preserve_dev(struct iommufd_ucmd *ucmd,
+						u32 dev_id)
+{
+#ifdef CONFIG_IOMMU_LIVEUPDATE
+	struct iommufd_device *idev;
+	int rc;
+
+	idev = iommufd_get_device(ucmd, dev_id);
+	if (IS_ERR(idev))
+		return PTR_ERR(idev);
+
+	mutex_lock(&ucmd->ictx->liveupdate_mutex);
+	rc = __iommufd_device_preserve(idev, 0);
+	mutex_unlock(&ucmd->ictx->liveupdate_mutex);
+
+	iommufd_put_object(ucmd->ictx, &idev->obj);
+	return rc;
+#else
+	return -EOPNOTSUPP;
+#endif
+}
+
 int iommufd_test(struct iommufd_ucmd *ucmd)
 {
 	struct iommu_test_cmd *cmd = ucmd->cmd;
@@ -2202,6 +2229,8 @@ int iommufd_test(struct iommufd_ucmd *ucmd)
 		return iommufd_test_dmabuf_revoke(ucmd,
 						  cmd->dmabuf_revoke.dmabuf_fd,
 						  cmd->dmabuf_revoke.revoked);
+	case IOMMU_TEST_OP_LIVEUPDATE_PRESERVE_DEV:
+		return iommufd_test_liveupdate_preserve_dev(ucmd, cmd->id);
 	default:
 		return -EOPNOTSUPP;
 	}
diff --git a/tools/testing/selftests/iommu/.gitignore b/tools/testing/selftests/iommu/.gitignore
index 7d0703049eba..76222b80a4e8 100644
--- a/tools/testing/selftests/iommu/.gitignore
+++ b/tools/testing/selftests/iommu/.gitignore
@@ -1,3 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0-only
+*.d
 /iommufd
 /iommufd_fail_nth
+/iommufd_liveupdate_kexec_test
diff --git a/tools/testing/selftests/iommu/Makefile b/tools/testing/selftests/iommu/Makefile
index 84abeb2f0949..89be2ff830c6 100644
--- a/tools/testing/selftests/iommu/Makefile
+++ b/tools/testing/selftests/iommu/Makefile
@@ -7,4 +7,25 @@ TEST_GEN_PROGS :=
 TEST_GEN_PROGS += iommufd
 TEST_GEN_PROGS += iommufd_fail_nth
 
+TEST_GEN_PROGS_EXTENDED += iommufd_liveupdate_kexec_test
+
 include ../lib.mk
+include ../liveupdate/lib/libliveupdate.mk
+
+CFLAGS += -I$(top_srcdir)/tools/include
+CFLAGS += -MD
+CFLAGS += $(EXTRA_CFLAGS)
+
+TEST_O := $(patsubst %, %.o, $(TEST_GEN_PROGS_EXTENDED))
+$(TEST_O): $(OUTPUT)/%.o: %.c
+	$(CC) $(CFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -c $< -o $@
+
+TEST_DEP_FILES := $(patsubst %.o, %.d, $(LIBLIVEUPDATE_O) $(TEST_O))
+-include $(TEST_DEP_FILES)
+
+$(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: $(OUTPUT)/%.o $(LIBLIVEUPDATE_O)
+	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH) $< $(LIBLIVEUPDATE_O) $(LDLIBS) -o $@
+
+EXTRA_CLEAN += $(TEST_O)
+EXTRA_CLEAN += $(TEST_DEP_FILES)
+EXTRA_CLEAN += $(patsubst %, %.d, $(TEST_GEN_PROGS))
diff --git a/tools/testing/selftests/iommu/iommufd_liveupdate_kexec_test.c b/tools/testing/selftests/iommu/iommufd_liveupdate_kexec_test.c
new file mode 100644
index 000000000000..51af65862949
--- /dev/null
+++ b/tools/testing/selftests/iommu/iommufd_liveupdate_kexec_test.c
@@ -0,0 +1,292 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+/*
+ * Copyright (c) 2026, Google LLC.
+ * Samiullah Khawaja <skhawaja@google.com>
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <stdbool.h>
+#include <unistd.h>
+#include <limits.h>
+
+#define __EXPORTED_HEADERS__
+#include <linux/falloc.h>
+#include <linux/iommufd.h>
+#include <linux/types.h>
+#include <linux/vfio.h>
+#include <linux/sizes.h>
+#include <libliveupdate.h>
+
+#include "../kselftest.h"
+#include "../../../../drivers/iommu/iommufd/iommufd_test.h"
+
+#define ksft_assert(condition) \
+	do { \
+		if (!(condition)) \
+			fail_exit("Failed: %s", #condition); \
+	} while (0)
+
+static const char *device_cdev_path;
+static const char state_session[] = "state-iommufd-cdev";
+static const char iommufd_session[] = "iommufd-test-cdev";
+
+static const uint64_t STATE_TOKEN;
+static const uint64_t IOMMUFD_TOKEN = 0x123456;
+static const uint64_t HWPT_TOKEN = 0x789012;
+static const uint64_t MEMFD_TOKEN = 0x890123;
+
+static int open_cdev(const char *vfio_cdev_path)
+{
+	int cdev_fd;
+
+	cdev_fd = open(vfio_cdev_path, O_RDWR);
+	if (cdev_fd < 0)
+		ksft_exit_skip("Failed to open VFIO cdev: %s\n", vfio_cdev_path);
+
+	return cdev_fd;
+}
+
+static int open_iommufd(void)
+{
+	int iommufd;
+
+	iommufd = open("/dev/iommu", O_RDWR);
+	if (iommufd < 0)
+		ksft_exit_skip("Failed to open /dev/iommu. IOMMUFD support not enabled.\n");
+
+	return iommufd;
+}
+
+static int create_memfd(size_t size)
+{
+	int fd, ret;
+
+	fd = memfd_create("buffer", 0);
+	if (fd < 0)
+		fail_exit("memfd_create failed");
+
+	ret = ftruncate(fd, size);
+	if (ret)
+		fail_exit("ftruncate failed");
+
+	return fd;
+}
+
+#define test_ioctl(fd, cmd, arg) \
+	do { \
+		if (ioctl(fd, cmd, arg)) \
+			fail_exit("ioctl(%s) failed", #cmd); \
+	} while (0)
+
+#define test_luo_session_preserve_fd(session, fd, token) \
+	do { \
+		if (luo_session_preserve_fd(session, fd, token)) \
+			fail_exit("luo_session_preserve_fd(%s) failed", #token); \
+	} while (0)
+
+static uint32_t setup_iommufd(int iommufd, int memfd, int cdev_fd,
+			      uint32_t *dev_id)
+{
+	struct vfio_device_bind_iommufd bind = {
+		.argsz = sizeof(bind),
+		.flags = 0,
+		.iommufd = iommufd,
+	};
+	struct iommu_ioas_alloc alloc_data = {
+		.size = sizeof(alloc_data),
+		.flags = 0,
+	};
+	struct iommu_hwpt_alloc hwpt_alloc = {
+		.size = sizeof(hwpt_alloc),
+		.flags = 0,
+	};
+	struct vfio_device_attach_iommufd_pt attach_data = {
+		.argsz = sizeof(attach_data),
+		.flags = 0,
+	};
+	struct iommu_hwpt_liveupdate_mark_preserve mark_preserve = {
+		.size = sizeof(mark_preserve),
+		.hwpt_token = HWPT_TOKEN,
+	};
+	struct iommu_ioas_map_file map_file = {
+		.size = sizeof(map_file),
+		.length = SZ_1M,
+		.flags = IOMMU_IOAS_MAP_WRITEABLE |
+				IOMMU_IOAS_MAP_READABLE |
+				IOMMU_IOAS_MAP_FIXED_IOVA,
+		.iova = SZ_4G,
+		.fd = memfd,
+		.start = 0,
+	};
+
+	test_ioctl(cdev_fd, VFIO_DEVICE_BIND_IOMMUFD, &bind);
+
+	test_ioctl(iommufd, IOMMU_IOAS_ALLOC, &alloc_data);
+
+	hwpt_alloc.dev_id = bind.out_devid;
+	hwpt_alloc.pt_id = alloc_data.out_ioas_id;
+	test_ioctl(iommufd, IOMMU_HWPT_ALLOC, &hwpt_alloc);
+
+	attach_data.pt_id = hwpt_alloc.out_hwpt_id;
+	test_ioctl(cdev_fd, VFIO_DEVICE_ATTACH_IOMMUFD_PT, &attach_data);
+
+	map_file.ioas_id = alloc_data.out_ioas_id;
+	test_ioctl(iommufd, IOMMU_IOAS_MAP_FILE, &map_file);
+
+	map_file.iova = SZ_4G + SZ_1M;
+	map_file.start = SZ_1M;
+	test_ioctl(iommufd, IOMMU_IOAS_MAP_FILE, &map_file);
+
+	mark_preserve.hwpt_id = attach_data.pt_id;
+	if (ioctl(iommufd, IOMMU_HWPT_LIVEUPDATE_MARK_PRESERVE, &mark_preserve)) {
+		if (errno == ENOTTY)
+			ksft_exit_skip("IOMMU live update support not enabled\n");
+		fail_exit("IOMMU_HWPT_LIVEUPDATE_MARK_PRESERVE failed");
+	}
+
+	*dev_id = bind.out_devid;
+	return alloc_data.out_ioas_id;
+}
+
+/* Preserve the IOMMU state of the device, using the iommufd selftest support. */
+static int preserve_device(int iommufd, uint32_t dev_id)
+{
+	struct iommu_test_cmd cmd = {
+		.size = sizeof(cmd),
+		.op = IOMMU_TEST_OP_LIVEUPDATE_PRESERVE_DEV,
+		.id = dev_id,
+	};
+
+	return ioctl(iommufd, IOMMU_TEST_CMD, &cmd);
+}
+
+static void before_kexec(int luo_fd)
+{
+	struct iommu_ioas_unmap unmap = {
+		.size = sizeof(unmap),
+		.iova = SZ_4G + SZ_1M,
+		.length = SZ_1M,
+	};
+	int iommufd, cdev_fd, memfd, session;
+	uint32_t ioas_id, dev_id;
+
+	create_state_file(luo_fd, state_session, STATE_TOKEN, /*next_stage=*/2);
+
+	session = luo_create_session(luo_fd, iommufd_session);
+	if (session < 0)
+		fail_exit("luo_create_session failed");
+
+	iommufd = open_iommufd();
+	memfd = create_memfd(SZ_2M);
+	cdev_fd = open_cdev(device_cdev_path);
+
+	ioas_id = setup_iommufd(iommufd, memfd, cdev_fd, &dev_id);
+
+	/* Cannot preserve the device before its HWPT is preserved. */
+	if (!preserve_device(iommufd, dev_id))
+		fail_exit("Preserving device before iommufd should fail");
+	if (errno == ENOTTY)
+		ksft_exit_skip("IOMMUFD selftest support not enabled\n");
+
+	/* Cannot preserve iommufd without preserving memfd. */
+	if (!luo_session_preserve_fd(session, iommufd, IOMMUFD_TOKEN))
+		fail_exit("Preserving iommufd without memfd should fail");
+
+	if (fallocate(memfd, FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE,
+		      SZ_1M, SZ_1M))
+		fail_exit("fallocate punch hole failed");
+
+	test_luo_session_preserve_fd(session, memfd, MEMFD_TOKEN);
+
+	/* Cannot preserve iommufd when mapped memfd pages have a hole punched. */
+	if (!luo_session_preserve_fd(session, iommufd, IOMMUFD_TOKEN))
+		fail_exit("Preserving iommufd with hole-punched pages should fail");
+
+	unmap.ioas_id = ioas_id;
+	test_ioctl(iommufd, IOMMU_IOAS_UNMAP, &unmap);
+
+	test_luo_session_preserve_fd(session, iommufd, IOMMUFD_TOKEN);
+
+	if (preserve_device(iommufd, dev_id))
+		fail_exit("Preserving device failed");
+
+	if (!preserve_device(iommufd, dev_id) || errno != EBUSY)
+		fail_exit("Preserving device twice should fail with EBUSY");
+
+	/* Closing the session unpreserves the device and the iommufd. */
+	close(session);
+	session = luo_create_session(luo_fd, iommufd_session);
+	if (session < 0)
+		fail_exit("luo_create_session failed");
+
+	test_luo_session_preserve_fd(session, memfd, MEMFD_TOKEN);
+	test_luo_session_preserve_fd(session, iommufd, IOMMUFD_TOKEN);
+
+	if (preserve_device(iommufd, dev_id))
+		fail_exit("Preserving device failed");
+
+	close(luo_fd);
+	daemonize_and_wait();
+}
+
+static void after_kexec(int luo_fd, int state_session_fd)
+{
+	struct vfio_device_bind_iommufd bind = {
+		.argsz = sizeof(bind),
+		.flags = 0,
+	};
+	int iommufd, cdev_fd, session, stage;
+
+	restore_and_read_stage(state_session_fd, STATE_TOKEN, &stage);
+	ksft_assert(stage == 2);
+
+	/* The restored device is owned until its iommufd is restored. */
+	cdev_fd = open(device_cdev_path, O_RDWR);
+	if (cdev_fd < 0)
+		fail_exit("Failed to open VFIO cdev: %s", device_cdev_path);
+
+	bind.iommufd = open("/dev/iommu", O_RDWR);
+	if (bind.iommufd < 0)
+		fail_exit("Failed to open /dev/iommu");
+
+	if (!ioctl(cdev_fd, VFIO_DEVICE_BIND_IOMMUFD, &bind) || errno != EPERM)
+		fail_exit("Binding the restored device should fail with EPERM");
+
+	session = luo_retrieve_session(luo_fd, iommufd_session);
+	if (session < 0)
+		fail_exit("luo_retrieve_session failed");
+
+	iommufd = luo_session_retrieve_fd(session, IOMMUFD_TOKEN);
+	if (iommufd >= 0)
+		fail_exit("iommufd should not be retrievable yet");
+
+	/* Should fail */
+	if (luo_session_finish(session) == 0)
+		fail_exit("luo_session_finish should fail if iommufd is not restored");
+
+	if (luo_session_finish(state_session_fd) < 0)
+		fail_exit("luo_session_finish for state session");
+	close(state_session_fd);
+
+	ksft_print_msg("[STAGE 2] Test passed\n");
+}
+
+int main(int argc, char *argv[])
+{
+	/* Skip the stage option, luo_test() parses it again. */
+	while (getopt(argc, argv, "s:") != -1)
+		;
+
+	if (optind >= argc)
+		ksft_exit_fail_msg("Usage: %s [-s <stage>] <vfio_cdev_path>\n",
+				   argv[0]);
+
+	device_cdev_path = argv[optind];
+
+	return luo_test(argc, argv, state_session, before_kexec, after_kexec);
+}
-- 
2.56.1.987.g2ec0ab4260-goog

