Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837113;
	b=IGmhyhRNIWJ7KGIDqFtKfoZS7tOtbnaXX6DFJlmJvZtqI+FLzJ+6GAAShIlEPFNHqBPo
	 UFeYmb8NJWOU9BhL0tWt2UM7O9rqluQgi/qlu0ZhoxjsbqAzHIH0ZaRF8xwzCDULwchxQ
	 iAn9U83hlkITlcwV8Xd2288zu0H7UfmuEv+8hI+apL8nHJOtxFL2vIiAmfUwYSa9LR9h4
	 V1A3e4K1tmVEtWQ59SniwHHkGsNCLChz2H8qIr0EbANr1TSNEpg58VTDUqw60FnTbakeL
	 0Vr8F30WoZT4Mo0/+1T+8w5ZstY+P7VXlIPzDGZ1+9Rd0kMOJKzB9WwtEBFPmkcO8eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837113;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=77GVVakMujb3ZPjhCIO8O/MNTJq2Jq+D7Ofn/9GH/fk=;
	b=2jXgo8xwfVacdOVO5fsYShkHcE5VINLzPBLc33fyI8WWjlfWZ5yCNtheAFzyqjIq+i3K
	 PYQL06KfAsvs4JMa0dIXqjLlxyzPrLLB+U15Qwi0WzVbykfDbAVxvWXbxlTtCeAlzjC8o
	 1SNENp6lXfEMId44VW8hxc5lYmoYX57L+ikW/N/1qfJVoFWK2WaJx6jqa2qjh4EOztst6
	 DD0Au8uGeAeXSbdqSOdMvb2sKTUr1QUZZjH6TlSWn6kdnnR3n5GsQMfZyjuia5xYmVnkB
	 quDQ/awueJzH/QK+3bXfeROrTC50oF1A70HxuJ41a+SuK9jxgNp/tWNo7/QxPq/ERtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NhKrUzcL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B921606A32F
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 17:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B921606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NhKrUzcL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796837112;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=77GVVakMujb3ZPjhCIO8O/MNTJq2Jq+D7Ofn/9GH/fk=;
	b=NhKrUzcLaMFo0R/00E8dgjdktDpUHVtufE5X+b8Ev5nhPS1StJEjbl6ms2s6gC4gytio6j
	seEOeVazn+aev8EDV0xvBabX9moXxBD5VQQ6NXCTExXMF9h+u9JW7wxT7EXpTh0Gasb16l
	xypIjRNKeH+f7834vPa64p8s6BzwNGY=
X-MC-Rep: binary re single
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-353-M388LMfSPgu4Z3KZlr-wBg-1; Wed, 9 Dec 2026 17:25:10 +0000
X-MC-Unique: M388LMfSPgu4Z3KZlr-wBg-1
X-Mimecast-MFC-AGG-ID: M388LMfSPgu4Z3KZlr-wBg_1796837109
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d62b80650so24859281cf.1
        for <iommu@lists.linux.dev>; Wed, 09 Dec 2026 09:25:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837109; x=1797441909;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NgOrU/OL0ZdDQy2baGUj9Ixy0fSEWt4xAQpIHfX2jT4=;
        b=DXyMUsBLveQMrLmjHtbd07/XIOYqJ9fVoDePIt66NiFLDTuo2TWbQqsX29DUbWwK63
         yTSuQfIaEodxG8AN+i4AbjFeQRP4nvK3d4diZBhTWRCNYSgO5pNKQoBCrkZ4gNOS23cN
         CxGC08PgyK3oO3FHi6hfAhg7vdTUoW8hWLJcGdMxPkEcW77cMPSDASoPc99YmdFvp7/d
         3bufWH6Rcrrhdv8rD4r5cRq32SGc/fSrS8uNgAvaSk+hl5g0Ml4G7kkMP7HbtIp90XuF
         VVF33LRR7byCgme2lX2Nj8klqvg2bcGseIq4zoCB6W3WXLr8PEs+BTAB4O3TpPMWHieC
         PnZw==
X-Forwarded-Encrypted: i=1; AL+hErFr5f5VMj9cizTDD9PPTJEy7J5uVVXK1nedk04mAEwcSPT+zG/oep6/7619amBrEdpHAwETZA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHMH9bJu26cqfDoCJWp55/s2UBbGKAtnoRzl1k7VOR3XEveqCMF
	VdO/vGLWggSI8A6CyeshgSy2n8Gl6VWbVLZmea/XNWM2eG1XBvkc8SnrrNxvq5tx96VknM9/XFp
	8TbuGcnidBQuqnNr4t4+96egxTDIVV2k0vuXT50hGnzLJ8zDyO1grd739
X-Gm-Gg: AZFdTZcmPw2eSsRhKQVgnqnFh2hU83UA4hheqyulxxZqgp55JbQjIyQ3Byyv8QI9308
	D3pxtbxZYibaNN8mVcxIwPK4fOHmsrullvRdDXYPf9LL9s0ni3eV44rsv5xe/9DrprDSWXkzuiL
	iUDbFdvc2ha7aCNSiGZ9ZIKnPHEhrVgbDrfItwH1FGODmUYlux5K5zOQQF973PAU+MWume8jBIO
	cnkQ9wWyJFIH5AFaf+Qkz5+hGQmdBJF10m6AYS2iXnbGVasMzEh9RRYcY61jJHtce9MWqg2nTQ2
	xOirwAUo5sTDOA3CWdFHDt2Te89H74PzlKR7RVQWEdOBg2ReXtYZR5yr/ljVteQ1Xysgq51LwUm
	4PO3Hh3uhrnOSKlS1H2ZJqyd8ee2Ws5BI/cv8sq9DLA3a4yQwXm1HLuS8b1f9cJj2VF3BfX28Zu
	yxpQpiKmbA54/3V5WVceVnhVUpI7drdBThUlvn5UGqo12XGwA3M40Aln1imn1Fsgph3FtP/z8=
X-Received: by 2002:a05:622a:4296:b0:55d:2e32:fea0 with SMTP id d75a77b69052e-55e7da74da0mr51556301cf.67.1796837109382;
        Wed, 09 Dec 2026 09:25:09 -0800 (PST)
X-Received: by 2002:a05:622a:4296:b0:55d:2e32:fea0 with SMTP id d75a77b69052e-55e7da74da0mr51555241cf.67.1796837108664;
        Wed, 09 Dec 2026 09:25:08 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31484fesm22720346d6.19.2026.12.09.09.25.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:25:07 -0800 (PST)
Message-ID: <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
Subject: Re: [PATCH v2] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
From: Laurence Oberman <loberman@redhat.com>
To: Tobias Laas <tobias.laas@posteo.de>, linux-block@vger.kernel.org, 
	linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org
Cc: sashiko-reviews@lists.linux.dev, Johnathan Chan
 <johnathanc@novasilicon.dev>,  =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?=	
 <70sp@protonmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, Baolu
 Lu	 <baolu.lu@linux.dev>, Bart Van Assche <bvanassche@acm.org>, Lu Baolu	
 <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel	
 <joro@8bytes.org>, Damien Le Moal <dlemoal@kernel.org>, Jens Axboe	
 <axboe@kernel.dk>, David Woodhouse <dwmw2@infradead.org>, Will Deacon	
 <will@kernel.org>, Niklas Cassel <cassel@kernel.org>, Aigeus
 <info@aigeus.net>, 	regressions@lists.linux.dev
Date: Wed, 09 Dec 2026 12:25:06 -0500
In-Reply-To: <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
	 <sashiko-outbox-256317@kernel.org>
	 <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: JQ_PAQ3rJflFI0b8RLmx5r5h_xYn-Fn8npACj6Om7Os_1796837109
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2026-12-09 at 12:27 +0000, Tobias Laas wrote:
> Intel Haswell client processors have two DMAR units, one for the
> integrated graphics (dmar0) and one for all other devices (dmar1).
> While
> the latter supports superpages, they must be disabled when the
> integrated
> graphics is enabled to avoid DMAR faults. According to section 3.1 of
> volume 1 of the Intel Haswell client datasheets (328897-010, 328901-
> 006
> and 329001-007), the BIOS is required to disable superpages in this
> case,
> but unfortunately some implementations don't.
>=20
> This can result in DMAR faults like:
> DMAR: DRHD: handling fault status reg 3
> DMAR: [DMA: Write NO_PASID] Request device [0000:00:1f.2] fault addr
> 0xff400000 [fault reason 0x0c] non-zero reserved fields in PTE
>=20
> Before v6.13-rc1, the superpage level used was the smallest common
> denominator across all DMAR units. Since the Haswell graphics DMAR
> unit
> reports SLLPS =3D 0, superpages were not used when the integrated
> graphics
> was enabled. In this case, the BIOS exposes two DMAR units; it only
> exposes one DMAR unit when integrated graphics is disabled.
>=20
> Commit c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
> changed this by determining the supported superpage level
> independently
> for each DMAR unit. So the non-graphics DMAR unit can now use
> superpage
> mappings even though the graphics DMAR unit does not support them,
> resulting in the faults described above.
>=20
> Various non-graphics devices can trigger these when intel_iommu=3Don,
> including an NVIDIA GeForce GTX 970 passed through to a QEMU/KVM
> guest,
> an AMD Radeon RX 5500 XT, and the Intel AHCI controller (device
> 1f.2).
>=20
> The issue becomes easier to trigger with commit 9b8b84879d4a ("block:
> Increase BLK_DEF_MAX_SECTORS_CAP") 6.17-rc1, which increased the
> default
> max_sectors limit from 2560 to 8192. Since a superpage mapping can be
> used
> for I/O requests when max_sectors =E2=89=A5 4089, this change uncovers th=
e
> problem
> on my system: the kernel fails to mount the rootfs (XFS) on a SATA
> SSD
> connected to the Intel AHCI controller due to DMAR faults.
>=20
> The issue can also be reproduced with the following commands:
> echo 4096 > /sys/block/sda/queue/max_sectors_kb # Only needed before
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # v6.17-rc1
> echo 64 > /proc/sys/vm/nr_hugepages
> fio --name=3Dsp --filename=3D/dev/sda --direct=3D1 --readonly \
> =C2=A0=C2=A0=C2=A0 --rw=3Dread --bs=3D2M --iomem=3Dmmaphuge --iodepth=3D8=
 --ioengine=3Dlibaio
> \
> =C2=A0=C2=A0=C2=A0 --runtime=3D30 --time_based
>=20
> Since passing intel_iommu=3Don,sp_off avoids the problem, disable
> superpages
> early during boot with a PCI fixup when a Haswell integrated graphics
> device is present (with IDs from include/drm/intel/pciids.h ).
>=20
> The issue appears to be limited to Haswell client processors: earlier
> Intel Core generations do not support superpages in their IOMMUs,
> while
> both DMAR units support superpages starting with Broadwell.
>=20
> Tested on an ASRock H97M Pro4 mainboard (BIOS P2.30) with an Intel
> Core
> i5-4590 CPU and a Samsung SSD 860 PRO 1TB (FW: RVM02B6Q).
>=20
> Fixes: c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
> Closes:
> https://lore.kernel.org/20260929151832.80069-1-johnathanc@novasilicon.dev
> Reported-by: Johnathan Chan <johnathanc@novasilicon.dev>
> Closes:
> https://lore.kernel.org/56ce85d5-e0b9-407c-9a86-708111a8a509@linux.intel.=
com
> Reported-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> Reported-by: Aigeus <info@aigeus.net>
> Closes:
> https://lore.kernel.org/5ad27a97aafbc08a8702d5b90d09cd59@posteo.de
> Reported-by: Tobias Laas <tobias.laas@posteo.de>
> Suggested-by: Bart Van Assche <bvanassche@acm.org>
> Suggested-by: Laurence Oberman <loberman@redhat.com>
> Link: https://askubuntu.com/q/1565093
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D220693
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D221545
> Link: https://bugs.debian.org/1112627
> Link: https://github.com/omacom/omarchy/issues/12550
> Assisted-by: LLM
> Signed-off-by: Tobias Laas <tobias.laas@posteo.de>
> Co-developed-by: Johnathan Chan <johnathanc@novasilicon.dev>
> Signed-off-by: Johnathan Chan <johnathanc@novasilicon.dev>
> Co-developed-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> Signed-off-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> Cc: stable@vger.kernel.org
> ---
> Changes in v2:
> - Fixed a logical error in the description identified by Sashiko AI
> review
> - Merged the 60 DECLARE_PCI_FIXUP_HEADER into a single
> =C2=A0 DECLARE_PCI_FIXUP_CLASS_HEADER re-using INTEL_HSW_IDS from
> =C2=A0 include/drm/intel/pciids.h as suggested by Sashiko AI review
> ---
> =C2=A0drivers/iommu/intel/iommu.c | 28 ++++++++++++++++++++++++++++
> =C2=A01 file changed, 28 insertions(+)
>=20
> diff --git a/drivers/iommu/intel/iommu.c
> b/drivers/iommu/intel/iommu.c
> index 5a2e705a2f2e..7c1ccaea7016 100644
> --- a/drivers/iommu/intel/iommu.c
> +++ b/drivers/iommu/intel/iommu.c
> @@ -23,6 +23,7 @@
> =C2=A0#include <linux/syscore_ops.h>
> =C2=A0#include <linux/tboot.h>
> =C2=A0#include <uapi/linux/iommufd.h>
> +#include <drm/intel/pciids.h>
>=20
> =C2=A0#include "iommu.h"
> =C2=A0#include "../dma-iommu.h"
> @@ -4143,6 +4144,33 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL,
> 0x2e30, quirk_iommu_rwbf);
> =C2=A0DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e40,
> quirk_iommu_rwbf);
> =C2=A0DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e90,
> quirk_iommu_rwbf);
>=20
> +#define INTEL_DEV_ID(_id, ...) (_id)
> +static const unsigned short intel_haswell_igfx_dev_ids[] =3D {
> +=09INTEL_HSW_IDS(INTEL_DEV_ID)
> +};
> +
> +static void quirk_iommu_no_superpage(struct pci_dev *dev)
> +{
> +=09int i;
> +
> +=09if (risky_device(dev))
> +=09=09return;
> +=09/*
> +=09 * Haswell requires superpages to be disabled when
> integrated
> +=09 * graphics is enabled
> +=09 */
> +=09for (i =3D 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++)
> {
> +=09=09if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i]) {
> +=09=09=09pci_info(dev, "Disabling IOMMU
> superpages\n");
> +=09=09=09intel_iommu_superpage =3D 0;
> +=09=09=09break;
> +=09=09}
> +=09}
> +}
> +
> +DECLARE_PCI_FIXUP_CLASS_HEADER(PCI_VENDOR_ID_INTEL,
> +=09PCI_ANY_ID, PCI_BASE_CLASS_DISPLAY, 16,
> quirk_iommu_no_superpage);
> +
> =C2=A0#define GGC 0x52
> =C2=A0#define GGC_MEMORY_SIZE_MASK=09(0xf << 8)
> =C2=A0#define GGC_MEMORY_SIZE_NONE=09(0x0 << 8)
>=20
Hi Tobias,

Reviewed-by: Laurence Oberman <loberman@redhat.com>

Nice simplification using INTEL_HSW_IDS.=20

Regards,
Laurence
