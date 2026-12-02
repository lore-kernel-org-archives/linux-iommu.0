Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201332;
	b=ldtE2A6+MzW9fY97oCKwUdteAM1HQT9piUfCzqBdB0jtJvNG9anvhDPX4T0XmZ8n+ClL
	 Qut3RnK3COVnAoXMvLCOgeDeKBSwvBEwltI8Giun8uWVfJk1kODg5rviUd4whz2o4WYcD
	 0kwc1wA+cNsfo3iT9UTEk5WCUeOXoPuNzioiqIHF9Xxbue3PVQ7WeMbxjuhNejN+7UjDA
	 QIeziDyrw2Z/yLF3JlgTK9Urf6qlK8QbEAXrYuElzGgDBoapWqAXcIcqBBqK+WKRAPIdO
	 h/BaYhHG4LhMNMMh4rGheGA490jxQP/EYocdrypF//1DsasKjyjwZd9YmW2uZR+/3Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201332;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=KdCqEYVB2c6Vr2pap8qZsgC2dZzkGpSLThUYvMQyt6s=;
	b=RO1mGbYkrXq3iXb2byq8U21Qnsslc9us0peX2LBt48aH0ARL8b9AJH1OYiG5djoGZOyj
	 mQnoZqHQae1DgiF0Akhkq5iSRFlPdCHH4hhyv3N7pSNix5pUoaEuyJPzcfYOodFKufsH6
	 NOjRluHwjKuE9qr8mEpSmkjA2FNjyG0JXPsGCyQ4gHqq91xumCqIZGlZ+eVZgoDY5l09J
	 Rzhuue1mrBL/GJDO35hJ7m0TfrwWCGLxymTRGe7IbFZm+UhkZLkgyJy1cLEzfdZFQe9mx
	 17gn8/Hboh5Kt1yOONbSBONWEczx0NHLJJuHwLP4Wp84u2AfY7rP1ufLXbL+DrpGwjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smail.nju.edu.cn;
	spf=pass smtp.mailfrom=smail.nju.edu.cn;
	dkim=pass header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=rOsygrnH;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696CB606A6A5
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 08:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 696CB606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=rOsygrnH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
	s=iohv2404; t=1796201283;
	bh=KdCqEYVB2c6Vr2pap8qZsgC2dZzkGpSLThUYvMQyt6s=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=rOsygrnHyaHakQKZyGw2t8yKt4HCzGpiSldWtrJQ+/WhEvVRuXwa6miZdNWLUilqe
	 P8JtreQa0QTCt86+uXojHqy1/ULdWOkQcN71Z8Mc2kbm6ebOFeUVGSl8Yf6meNe5wJ
	 Nk4WxGidz7ayhL7O8pKlRECoszyxCYknPFyqxTZI=
X-QQ-mid: esmtpsz17t1796201277t3538e52e
X-QQ-Originating-IP: aPNSnKMtNBb8juYcwDKxS3jPOKTpQP0AeuXiTmh+9m4=
Received: from hepeiyang-vm.wu.lxd ( [114.212.83.113])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 16:47:55 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 13740558323722476174
EX-QQ-RecipientCnt: 9
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
To: jgg@ziepe.ca,
	kevin.tian@intel.com
Cc: robin.murphy@arm.com,
	will@kernel.org,
	stable@vger.kernel.org,
	joro@8bytes.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Peiyang He <peiyang_he@smail.nju.edu.cn>
Subject: [PATCH] iommufd/selftest: Fix UAF in iommufd_test_pasid_check_hwpt
Date: Wed,  2 Dec 2026 16:47:40 +0800
Message-ID: <F41D7341E306F6F5+20261202084740.2071261-1-peiyang_he@smail.nju.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:smail.nju.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: MLyssK0sPeZUtolfpX4mpTux1FobEGbkhANC4W7pZjK/XMExUQFbG9WP
	YUbc/PMMkiqms+gFWBfjUCOzwhMadAdXw0SFEHX+FNo3m5UDom5wb38lxZ8YYLK2F1bcX2c
	xY9p6FucEoA6kDOkEJRf1Offs/FxDgj4EB8yeW+3IYYlc9Z/wxdxCufADNwnKbyHXF/Kf8q
	WHgaOH1Jt17D6gTJgqisTJmqdGXko7tG9CY43dyB698KYXzWwr+wn6wUNzjbguNHaSYQj/7
	8shb8dawpbcb94QkRlOz8B9Cb/nPxdPFW90rz/rNmrImm+xhsG6+3ukNYnBwj1Ez78yN0C4
	pfcImWZBm1KEOfEls54dMEYcjgKAFXWy0FlTrD13p31WseoRQkR7HTPLKIUnmEDdEa55Kr2
	eHVxO+zza2ghdwMFknfT4Non/47tzTSgk6Wpn4g86qPgkjpvRDOiSK+cHMmV5ftPrR8D1v0
	sA5Gj4Dz3ONxhG3Hg80tSbelhZS2+LyOMRVIMFpwAj5Dzs+f4QLS9mx9UDCWjSMmgfbHYJI
	TB1hcpGrTc6OUMxFBy0DptK8sDWUQqstWUU6ifvwyhBQnCPFNoPowq01CPm+MUYR3pLKnyK
	NSO2VPE1uXI/MIxpSfjftu5ZP0V2xeTRuHfpyhFWfJQq2Y5S5vNgTRwBxEnTfymgb3GeM1c
	eQ8B4NeM91Dm+JPmSJd6xOOpq4nEF21JQ+ZhBvO8WyVGELAZwUzrph5hazedZThYydN68kh
	6C+q+8joOHEeBFayy0A3rWfrnaQUG8lKCdCa2LIL5Q0K4RWX/iilvBkVWxkZE+sLWb9o6/V
	+mKBXGh5IM0x1OK52c/TWJ0x6SyU39Qz11S1w39vnJAm4HLl+n+lFXAQD7OhPyj7CO5JXQZ
	L3AizkfWvq9vPwbp55kpZ7xJ6Kx1mshTTJ3HX9D0Xsla7oAFJXngp+WcKapcWkxEY9fVFf6
	Hqti1BUrzFcnuXtlGp1FY+K9+ZEJxNEHJdHOUroArbAC4edpRGhfhyKANC7qdP8E2GmXjNR
	7XolYiaQ==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

iommufd_test_pasid_check_hwpt() calls iommu_attach_handle_get() and
dereferences handle->domain without synchronizing against concurrent
PASID detach or replace. Since iommu_attach_handle_get() only holds
xa_lock during the lookup and takes no reference on the handle, a
concurrent IOMMU_TEST_OP_PASID_DETACH or IOMMU_TEST_OP_PASID_REPLACE
can erase the entry and free struct iommufd_attach_handle before
handle->domain is read, causing a UAF.

Hold idev->igroup->lock across iommu_attach_handle_get()
and the handle->domain dereference, matching the locking used by
iommufd_device_get_attach_handle(). Also pass idev->igroup->group
directly to iommu_attach_handle_get().

Fixes: c1b52b0a97ae ("iommufd/selftest: Add test ops to test pasid attach/detach")
Cc: stable@vger.kernel.org
Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>
---
Found by our research tool based on Syzkaller when fuzzing Linux 7.1;
we manually write the PoC, confirm this bug exists in the latest Linux
and the fix is valid:

BUG: KASAN: slab-use-after-free in iommufd_test_pasid_check_hwpt drivers/iommu/iommufd/selftest.c:1830 [inline]
BUG: KASAN: slab-use-after-free in iommufd_test+0x1e17/0x5710 drivers/iommu/iommufd/selftest.c:2138
Read of size 8 at addr ffff888047f98f60 by task syz.1.250/11772

CPU: 1 UID: 0 PID: 11772 Comm: syz.1.250 Not tainted 7.1.0 #14 PREEMPT(full) 
Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_address_description+0x55/0x1e0 mm/kasan/report.c:378
 print_report+0x58/0x70 mm/kasan/report.c:482
 kasan_report+0x117/0x150 mm/kasan/report.c:595
 iommufd_test_pasid_check_hwpt drivers/iommu/iommufd/selftest.c:1830 [inline]
 iommufd_test+0x1e17/0x5710 drivers/iommu/iommufd/selftest.c:2138
 iommufd_fops_ioctl+0x469/0x600 drivers/iommu/iommufd/main.c:533
 vfs_ioctl fs/ioctl.c:51 [inline]
 __do_sys_ioctl fs/ioctl.c:597 [inline]
 __se_sys_ioctl+0x101/0x170 fs/ioctl.c:583
 do_syscall_x64 arch/x86/entry/syscall_64.c:63 [inline]
 do_syscall_64+0x15f/0x560 arch/x86/entry/syscall_64.c:94
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fee771a710d
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 90 f3 0f 1e fa 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 b0 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fee78138018 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 00007fee77435fa0 RCX: 00007fee771a710d
RDX: 00002000000004c0 RSI: 0000000000003ba0 RDI: 0000000000000003
RBP: 00007fee7724ec67 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fee77436038 R14: 00007fee77435fa0 R15: 00007ffe5695f2c0
 </TASK>

Allocated by task 11772:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3e/0x80 mm/kasan/common.c:78
 poison_kmalloc_redzone mm/kasan/common.c:398 [inline]
 __kasan_kmalloc+0x93/0xb0 mm/kasan/common.c:415
 kasan_kmalloc include/linux/kasan.h:263 [inline]
 __kmalloc_cache_noprof+0x33b/0x680 mm/slub.c:5420
 kmalloc_noprof include/linux/slab.h:950 [inline]
 kzalloc_noprof include/linux/slab.h:1188 [inline]
 iommufd_hwpt_attach_device drivers/iommu/iommufd/device.c:511 [inline]
 iommufd_hw_pagetable_attach+0x841/0xf20 drivers/iommu/iommufd/device.c:658
 iommufd_device_do_attach+0x27/0x40 drivers/iommu/iommufd/device.c:726
 iommufd_device_change_pt+0xfa/0xaf0 drivers/iommu/iommufd/device.c:957
 iommufd_device_attach+0x32/0xd0 drivers/iommu/iommufd/device.c:1007
 iommufd_test_pasid_attach drivers/iommu/iommufd/selftest.c:1864 [inline]
 iommufd_test+0x1335/0x5710 drivers/iommu/iommufd/selftest.c:2132
 iommufd_fops_ioctl+0x469/0x600 drivers/iommu/iommufd/main.c:533
 vfs_ioctl fs/ioctl.c:51 [inline]
 __do_sys_ioctl fs/ioctl.c:597 [inline]
 __se_sys_ioctl+0x101/0x170 fs/ioctl.c:583
 do_syscall_x64 arch/x86/entry/syscall_64.c:63 [inline]
 do_syscall_64+0x15f/0x560 arch/x86/entry/syscall_64.c:94
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Freed by task 11775:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3e/0x80 mm/kasan/common.c:78
 kasan_save_free_info+0x40/0x50 mm/kasan/generic.c:584
 poison_slab_object mm/kasan/common.c:253 [inline]
 __kasan_slab_free+0x5c/0x80 mm/kasan/common.c:285
 kasan_slab_free include/linux/kasan.h:235 [inline]
 slab_free_hook mm/slub.c:2689 [inline]
 slab_free mm/slub.c:6251 [inline]
 kfree+0x1ca/0x640 mm/slub.c:6566
 iommufd_hwpt_detach_device drivers/iommu/iommufd/device.c:558 [inline]
 iommufd_hw_pagetable_detach+0x354/0x6b0 drivers/iommu/iommufd/device.c:706
 iommufd_device_detach+0x21/0x80 drivers/iommu/iommufd/device.c:1059
 iommufd_test_pasid_detach drivers/iommu/iommufd/selftest.c:1909 [inline]
 iommufd_test+0x169a/0x5710 drivers/iommu/iommufd/selftest.c:2136
 iommufd_fops_ioctl+0x469/0x600 drivers/iommu/iommufd/main.c:533
 vfs_ioctl fs/ioctl.c:51 [inline]
 __do_sys_ioctl fs/ioctl.c:597 [inline]
 __se_sys_ioctl+0x101/0x170 fs/ioctl.c:583
 do_syscall_x64 arch/x86/entry/syscall_64.c:63 [inline]
 do_syscall_64+0x15f/0x560 arch/x86/entry/syscall_64.c:94
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

The buggy address belongs to the object at ffff888047f98f60
 which belongs to the cache kmalloc-16 of size 16
The buggy address is located 0 bytes inside of
 freed 16-byte region [ffff888047f98f60, ffff888047f98f70)
==================================================================

 drivers/iommu/iommufd/selftest.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/iommufd/selftest.c b/drivers/iommu/iommufd/selftest.c
index 25387969ab75..7565ed083087 100644
--- a/drivers/iommu/iommufd/selftest.c
+++ b/drivers/iommu/iommufd/selftest.c
@@ -1830,22 +1830,24 @@ static int iommufd_test_pasid_check_hwpt(struct iommufd_ucmd *ucmd,
 	struct iommu_domain *attached_domain;
 	struct iommu_attach_handle *handle;
 	struct iommufd_hw_pagetable *hwpt;
+	struct iommufd_device *idev;
 	struct selftest_obj *sobj;
-	struct mock_dev *mdev;
 	int rc = 0;
 
 	sobj = iommufd_test_get_selftest_obj(ucmd->ictx, cmd->id);
 	if (IS_ERR(sobj))
 		return PTR_ERR(sobj);
 
-	mdev = sobj->idev.mock_dev;
+	idev = sobj->idev.idev;
 
-	handle = iommu_attach_handle_get(mdev->dev.iommu_group,
+	mutex_lock(&idev->igroup->lock);
+	handle = iommu_attach_handle_get(idev->igroup->group,
 					 cmd->pasid_check.pasid, 0);
 	if (IS_ERR(handle))
 		attached_domain = NULL;
 	else
 		attached_domain = handle->domain;
+	mutex_unlock(&idev->igroup->lock);
 
 	/* hwpt_id == 0 means to check if pasid is detached */
 	if (!hwpt_id) {

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.43.0
