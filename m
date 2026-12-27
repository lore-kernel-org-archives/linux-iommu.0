Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360426;
	b=sxYD/RrlZ6E7jfAAi4fHUEis1ymUK/yp1yazq4yeh8vTPJfWgcTCg5OE6aqoq11t5Ltg
	 a9KIAX3ZnLnOSzIl9+qdPH+tyjPX9lsVUtSdpmIR1JV4jwugBkbqmKxffWzEbUXx8Qouf
	 Tjs/RUV/tSi380Zp7yx+z2kH7LyBzyv927sM7Ucdsxl6YtE46jfXBArSVhsIteivsEATO
	 qC7m7bu1K7oHqjAm6SsbmQgrbN330s+TpA950nqa4nIw0QC/II+nIKg3FcaD5hcO/clsY
	 F1IJI8adNzvINEYu31x4xQpmPHQG5+Zme4OC1a7JsHG1QpkhTEk6OpQ80O6X2BF6PqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360426;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=NbUsEXzhhWIhSZcEtnGCwX+5zzt3tyy7ibKqNkWrhqQ=;
	b=wQNKbFHHnxWbibXbyVNWIU0wBCZItiQZ17JElOUDTH70HZDib8R5PixN/wZYSaHDPSko
	 WKGV5NHyE06im+f7xxAaXaPnWE+zsXXz/JtJxhPd3ZyK5dQvQTijLCj4n31608yGsuKrZ
	 c5hx61rrjS2Od3NF1aZvIfLIILmAUNta6Fgv31ONwP+jqi6bORBy5LiHEtRVaHxRAkdpW
	 R//HIz13nYTEdK+CJFdd0vdva+Q7Hzp7ucjNv86fxQvlzQ2pud2OJEA4rrImcbe4vR14j
	 ktnycUhyBjzq/WjHXEVqL4I61UutKEAOJvwXHly3tcZjLiEapZxqKcdyTxFDpwlPs7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22465606A31F
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 08:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22465606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86667bee548so5355109a34.1
        for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 00:33:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360425; x=1798965225;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NbUsEXzhhWIhSZcEtnGCwX+5zzt3tyy7ibKqNkWrhqQ=;
        b=UjZOuiAGoDmgeWY5WxNuatLsHn5EuGgSKzYnYIuFLHvm4DRnLnygYY3NSP1Od3lB7N
         /qDV5b1A+BsxtbAhu0jiU4jBu6nblXmddyJbmgYmVqwwSG9FX0KIAJMQJAyhs+uIBc1E
         wdNINdlrMUMAa7FTqrV40t//XO7BAXoO4Gr9KLctICuvu0S/3B5BAM8BFeowF4qdf+0G
         he+6xnmfm771eLLo1J9nGp5ESOuDJ1K3NJPOXwG9j8+XzJCxZmolzLnwG4xkTr5e6Zz7
         u6dHc14GrIMdTwt3rr7REu+6L+Cm62oLi4AHZhH9HzTsjfIKh1H9TbllNFSiNHsdW7vp
         fkqQ==
X-Forwarded-Encrypted: i=1; AL+hErE9qrIusMjZnYEcLfeDMf9WMCi8iXuAdVaB7aERYQuZVdSQmfL68YRQJlDH24/WH5dkANztGQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFHTyX6e0LbstNG1Pm8VYTcIh1OTvI81qvc9eAiQCRZLjtLocb1
	a5BIMtpu2tCr2cMFidJSOtRUNB8n0gqSdsqw57hay4KGL8VofR7ykQK1vZ59E5PtypV3gVFt+af
	v+/od3T9RmXojhce4ZCOQZn2n+6H86bnW7JWkIlM4Bhi++niXfjbQaKrZ6d8=
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:164c:b0:4ab:230c:5faa with SMTP id
 5614622812f47-5899d7b3f6cmr14515011b6e.18.1798360425162; Sun, 27 Dec 2026
 00:33:45 -0800 (PST)
Date: Sun, 27 Dec 2026 00:33:45 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b30cd69.00b9346b.be1cf.0754.GAE@google.com>
Subject: [syzbot] [iommu?] [net?] KMSAN: uninit-value in dma_map_phys
From: syzbot <syzbot+0be490756ab5ac6cbbb2@syzkaller.appspotmail.com>
To: almasrymina@google.com, dtatulea@nvidia.com, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, m.szyprowski@samsung.com, 
	netdev@vger.kernel.org, pabeni@redhat.com, robin.murphy@arm.com, 
	sdf@fomichev.me, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    902b6b938e50 Merge tag 'for-7.5/io_uring-20261221' of git:..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=118b216b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=91dc2afa3484dd
dashboard link: https://syzkaller.appspot.com/bug?extid=0be490756ab5ac6cbbb2
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=1144b66b580000

The issue was bisected by AI to:

commit c153da3993549a420d706b8dced0bc2d84335b6f
Author: Mina Almasry <almasrymina@google.com>
Date:   Fri Oct 30 08:35:37 2026 +0000

    netdevsim: support devmem RX and TX bindings

reasoning:      https://syzkaller.appspot.com/ai_job?id=12a5a1df-ce31-41d2-b67a-fdd0c6ef8ac8

AI-generated root cause summary:
`page_pool_dma_map()` pre-maps freshly allocated, uninitialized order-0 pages
(allocated via `alloc_pages_bulk_node()` without `__GFP_ZERO`) using
`dma_map_page_attrs()` with `DMA_ATTR_SKIP_CPU_SYNC | DMA_ATTR_WEAK_ORDERING`
and `pool->p.dma_dir`. Because `nsim_create_page_pool()` configures `.dma_dir =
DMA_BIDIRECTIONAL` and enables `PP_FLAG_DMA_MAP` whenever the `netdevsim` bus
device has a non-NULL `dma_mask`, `dma_map_phys()` unconditionally calls
`kmsan_handle_dma(phys, size, DMA_BIDIRECTIONAL)` for non-MMIO mappings without
accounting for `DMA_ATTR_SKIP_CPU_SYNC`. `kmsan_handle_dma_page()` then runs
`kmsan_internal_check_memory()` across all 4096 bytes of the newly allocated
uninitialized page and reports a KMSAN uninit-value bug.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=0be490756ab5ac6cbbb2

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+0be490756ab5ac6cbbb2@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: c153da399354 ("netdevsim: support devmem RX and TX bindings")

8021q: adding VLAN 0 to HW filter on device eth9
=========
=====================================================
BUG: KMSAN: uninit-value in dma_map_phys+0x1b2/0x520 kernel/dma/mapping.c:181
 dma_map_phys+0x1b2/0x520 kernel/dma/mapping.c:181
 dma_map_page_attrs+0xbd/0x120 kernel/dma/mapping.c:202
 page_pool_dma_map+0x11b/0x7e0 net/core/page_pool.c:556
 __page_pool_alloc_netmems_slow+0x458/0xb90 net/core/page_pool.c:647
 page_pool_alloc_netmems+0x146/0x270 net/core/page_pool.c:688
 page_pool_alloc_pages include/net/page_pool/types.h:269 [inline]
 page_pool_dev_alloc_pages include/net/page_pool/helpers.h:104 [inline]
 nsim_pp_hold_write+0x7f6/0x9a0 drivers/net/netdevsim/netdev.c:970
 full_proxy_write+0x1aa/0x380 fs/debugfs/file.c:389
 vfs_write+0x45a/0x15a0 fs/read_write.c:670
 ksys_write+0x1da/0x470 fs/read_write.c:724
 __do_sys_write fs/read_write.c:735 [inline]
 __se_sys_write fs/read_write.c:732 [inline]
 __x64_sys_write+0x97/0xf0 fs/read_write.c:732
 x64_sys_call+0x19ce/0x3350 arch/x86/include/generated/asm/syscalls_64.h:2
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Uninit was created at:
 alloc_pages_bulk_noprof+0x1458/0x2020 mm/page_alloc.c:5420
 alloc_pages_bulk_node_noprof include/linux/gfp.h:231 [inline]
 __page_pool_alloc_netmems_slow+0x2d9/0xb90 net/core/page_pool.c:637
 page_pool_alloc_netmems+0x146/0x270 net/core/page_pool.c:688
 page_pool_alloc_pages include/net/page_pool/types.h:269 [inline]
 page_pool_dev_alloc_pages include/net/page_pool/helpers.h:104 [inline]
 nsim_pp_hold_write+0x7f6/0x9a0 drivers/net/netdevsim/netdev.c:970
 full_proxy_write+0x1aa/0x380 fs/debugfs/file.c:389
 vfs_write+0x45a/0x15a0 fs/read_write.c:670
 ksys_write+0x1da/0x470 fs/read_write.c:724
 __do_sys_write fs/read_write.c:735 [inline]
 __se_sys_write fs/read_write.c:732 [inline]
 __x64_sys_write+0x97/0xf0 fs/read_write.c:732
 x64_sys_call+0x19ce/0x3350 arch/x86/include/generated/asm/syscalls_64.h:2
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Bytes 0-4095 of 4096 are uninitialized
Memory access of size 4096 starts at ffff88813558f000

CPU: 0 UID: 0 PID: 6149 Comm: syz-executor386 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
=====================================================


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
