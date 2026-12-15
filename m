Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797342851;
	b=LVnqOe9tHkxTReFytw6x+lzyxG4HhM6wA2K1rAgEmTvBCmI8mP2u8ZgjvRWS2dH1GZNC
	 kRyc4ya+o/xKrSKzPNw3PHtBuYkKnTm08Uyp4bc9HVO7skgZBj+En72dk6/En8fEXLdkp
	 jyyfZKmQPD7Q5EMJ97Ga4kPwksB22Fke2yrlT+fgHA6wOmhdLJoRODY+S0aDyYMnKYxjQ
	 kd1Wr/q3XtR7GQUtrw0bKOrL6koBWOHi2sx8VmWGfjs7RkdheoU1R0DO+gagU5Z0ply8R
	 eOpfFbu/YGAHTHotgQDmE0DDsVlowuZFWQTq1FDj42Nhe36BHqrGuWiqqUIeVrcLK1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=njHGY5djWz6mJFRGOXguQFA8+0ganoB1ztZqqY9zmfA=;
	b=kn25shBFDRY5oteXqWIqVwZ9KzfsE4opBrWe0kuOiPXFyeJ9yVo2cMZOvrf5f4tntJG9
	 5dBJyeTEKQkke+6PlYOamTgCrpHwi4d4TJucd+8NHItcZwH/LeGA349y9Fx5AjzTr1DuD
	 iaNtGp1hBlZAWbVvrLTdRaI7AjDK6U+VFKyct1PGcFNPbF93HSLpKsart9MZughKpHDJ7
	 Y2UbLNq16x/OpxSxXxLhXyb9V0NFbK3sE9nkCrT1D45kdwn67GVN/oQytBIaQ5X8lmSqs
	 meXseFnTEskGuDBPqXVe1/GZFo/Qz71Q4hyAJjIy30tyASamzSfmlrUD7BLKwikS+7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Zv/Ls3Oz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8E1606A31F
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 13:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D8E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zv/Ls3Oz
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso1434414eec.0
        for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 05:54:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797342850; cv=none;
        d=google.com; s=arc-20260327;
        b=sHLyPlVoOjqCyrZ1ZiSMwNuamyHbI0rHrwyKQOPdZkCUF5tiL2deU3e7XsLck+mPPY
         fVwBckUlXcryiL/K++xyVdiLVlm3HMey0hYkX5C3RuJLD1Dk1JYJe6czxtl/BZ2WIfCF
         WW8mgnXS0cFQyJmIDx5iFsu8zBa1O33iWuWtOCrahv9Tog37z3BZ0FS3ke8raxMIYqjW
         LiXa+Ob99Dt16HxTeGy5LoSASiDXtZgNSZxx/ntph4ecK8KdqKMpWh7lhBtZ8cYCHayK
         jkkwoA81cyGJXSDDOBuxzPp7qGkH/miwBIHgnq2pxT3hP/SwSyktHmiRoVmECyEa/wnS
         E14g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=njHGY5djWz6mJFRGOXguQFA8+0ganoB1ztZqqY9zmfA=;
        fh=653RA2a4YYh9UfrdthtHRxCir/bkGAx9BuSEuDoezPw=;
        b=Q6qa2ocre2MMlJEh6hans+g42JMfKNzHw5Jv2PIvEUZ3WVQcd0Vb+bC9FODWENGH0x
         293IXPuJaAdkgBayBQgkgBWU+X+NybDqjZs8+xFWR7CEAE7HuHBpmCWoERjTbrdheZNL
         OV33HiYVmEWhmk97Z8yeXxOZyngUuiQ8fAzFTsTrj9YFilETP3K1hMC0+sGsfkjMb8oO
         Z9GIPzmW2RuUVNVYxFNm2gwd9WuDeysYyYoeipoVUZxvzoOI4lzewMRy2AiV2cbu+pQ0
         e3Cxvp+5WMfZ/bn3uUyPR9XJb2pztzuP9bXqg6Vce+FsNlI3Ms50LeypFbaOkc43MCWm
         b0+g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797342850; x=1797947650; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=njHGY5djWz6mJFRGOXguQFA8+0ganoB1ztZqqY9zmfA=;
        b=Zv/Ls3OzypdWFBZtFTCgmPP7COdMYBQVU+2UKDKUf08aF3JH3ShmIo7G97rt4q564g
         yOHMMBn4b/4UjOttMF0/g7LNOHHnDxtqHnhkwynOVEcxV6bomM+EskYsbAIGvtuzMAHD
         +ZY/Pgg/wYNuAW7ajxpIuZSpDSO1tBsUqbtARUCu04NIUtffjRnxqdAB4UJtzPX/p56w
         pU7PCGPetFNK1P1CkZl62SVMIPOzKE2V2eKeYNTr+En3v6wCUDDKTLLC6x/6jEhASIix
         gbw4cj1rHbNZpmJq0vpMwfzqP6spJESwCtX9l6PnYPmfYX128pKYYBLFA17qGHYu1DyG
         l0YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342850; x=1797947650;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=njHGY5djWz6mJFRGOXguQFA8+0ganoB1ztZqqY9zmfA=;
        b=1mmBTZ3csRpQaL2XH1t6Ik9I6s4UO3osNX7bCdkZSU7jwKZEWueBwi9q4IOtU60VaM
         8jBtnLBbSdZDZVvcrgjNkySwXE0Y8gPFYu3DOwmdmgWQEatF+nd0Z22YmGXPKWjFOFWq
         2Yq6Rc4VJZZ4Cjen812u5c3WyP+nmgON36MJVSdxC8TMCRHXkQoQP56xT/iUSXiTyS7p
         ZjO83Z+PMJpNXQic3SKd1oFriIsqbCBVp0W0xgKPs13gF7mxE4aWn5ITPx4O4SdXx0WO
         AAoc2fMTwV/6WQUmJWyaXAbGEkmM0Rv11LdCz8qZ7zi7LT5L67a8VMb6ir5cS2+30AgC
         tIWw==
X-Gm-Message-State: AB4q+uGtRV6mKNAbvLC5GyMZP3xpB1rrqOrIf2UKH6Nxx3AR8kQAF0T9
	rP3aZvqvc1IetYYYSkyYXp2eSuwAHQRsIh2FNmctbzS+PrCYkVpRtY2+stUY4eOicSd2MFSaxmh
	GYGxbichQ0/BhL6Lenm3tsVqmiif3fm4=
X-Gm-Gg: AZFdTZcMYUSLrgGlSlJb4FxcoixQ+Y6MHqDKdAD1un58ijt07v9ROvmRaoiPiGHndVq
	2d7lyv1RI39QkDhFz/Umay4svGwfgyDfIvP4ZZ6FoaisfqlkIEMNM/goc1Xft22t/KBh5Cx4VPA
	UktmVzXwlBUMS1GCyJ2fKP630bxRDMRDvCP7605QoSDqF+y11CyDI/H05aFNzMV2K9Grd3bmLfs
	nHLIAnM/g6YC/aq/o1XVjePOncSw8RWzdy59fbG2YvL1+T79rqFUArD1NFj0SATwioIEg1yduF7
	PskQKeJ9wcu+Aq/z9yuqIymv95RW7aHLxN6G+Z/JxH1wwko8Mf6FrW1eyRAfJSyM6/gEQCUHA7W
	k+4J34Mb7JV8afk7kCOdZF3eTiOFcMHxdNjXT
X-Received: by 2002:a05:7300:7301:b0:389:ebb6:7d48 with SMTP id
 5a478bee46e88-38a40b6b25bmr3096154eec.22.1797342849932; Tue, 15 Dec 2026
 05:54:09 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215053623.1221286-1-baolu.lu@linux.intel.com>
In-Reply-To: <20261215053623.1221286-1-baolu.lu@linux.intel.com>
From: Pe3k <pe3cek@gmail.com>
Date: Tue, 15 Dec 2026 14:53:57 +0100
X-Gm-Features: Aa3M54o9hox8pKvi3vObnRre9idytS0Gku_QO_X-vAvYCIhG_EkUMn1zwyXcW1k
Message-ID: <CAGvcwsAKx9fizg7+n-nD3kK3EjBuZw-nSZTqX4=GXVjWF_RO2g@mail.gmail.com>
Subject: Re: [PATCH 1/1] iommu/vt-d: Share RMRRs among functions of a root-bus
 PCI device
To: Lu Baolu <baolu.lu@linux.intel.com>
Cc: iommu@lists.linux.dev, Kevin Tian <kevin.tian@intel.com>, 
	Robin Murphy <robin.murphy@arm.com>, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Baolu,

Thanks for the patch.

I tested it on the HP MicroServer Gen8: v7.4-rc4 plus this patch,
intel_iommu=3Don, translated default domain (group 10 is DMA-FQ with
00:1f.0 and 00:1f.2). Each run is a fresh boot, 6 parallel copies of a
10 GiB file to ext4 on an AHCI disk, drop_caches, compare hashes, with
an iommu:map trace filtered to the RMRR (0xf1f7e000-0xf1f94fff).

To compare, I ran the same tree without the patch (same config, same
build), on the same day and disk.

  v7.4-rc4 + patch, 4 boots: all clean. 0 of 6 copies bad, no failed
      ATA commands, no DMAR errors, no WARN, and no mapping inside the
      RMRR in the trace.

  v7.4-rc4 without the patch, 3 boots: all failed.
      run 1: 94 failed commands ("Emask 0x40 (internal error)"),
             34 maps inside the RMRR (iova=3D0xf1f7e000 size=3D0 from
             iommu_dma_map_sg <=3D ata_qc_issue); libata retries saved
             the data
      run 2: 68 failed commands, 9 maps inside the RMRR; retries saved
             the data
      run 3: failed commands and 6 maps inside the RMRR, then the ext4
             journal aborted and the filesystem went read-only; after
             that every command to the disk failed, including INQUIRY,
             until reboot. SMART of the disk is clean, no errors in its
             log, and e2fsck afterwards found no damage.

All earlier runs on this machine in translated mode without a fix failed
as well: 6.12.118, 7.3.4 (4 runs, one ended in an NMI), 7.4-rc4,
v5.11 and c588072bba6b. 6 of them corrupted copied files. The clean runs
were 5.10, c588072bba6b's parent (2 runs), iommu=3Dpt, Jerry's one-line
iommu_dma_init_domain() change (2 runs) and now this patch.

Tested-by: Peter Nouza <pe3cek@gmail.com>

Thanks,
Peter

On Tue, Dec 15, 2026 at 6:49=E2=80=AFAM Lu Baolu <baolu.lu@linux.intel.com>=
 wrote:
>
> On an HP ProLiant MicroServer Gen8, slot 00:1f is a multi-function
> device on the root bus with only two functions, both conventional PCI
> functions without a PCIe or ACS capability:
>
>   pci 0000:00:1f.0: [8086:1c54] type 00 class 0x060100 conventional PCI e=
ndpoint
>   pci 0000:00:1f.2: [8086:1c02] type 00 class 0x010601 conventional PCI e=
ndpoint
>   pci 0000:00:1f.0: Adding to iommu group 10
>   pci 0000:00:1f.2: Adding to iommu group 10
>
> The ISA bridge (00:1f.0) and the AHCI controller (00:1f.2) are therefore
> not isolated from each other and share IOMMU group 10 and its default
> DMA domain. The firmware declares an RMRR (0xf1f7e000-0xf1f94fff) whose
> device scope lists only 00:1f.2.
>
> The default DMA domain is initialized by iommu_dma_init_domain() for
> the first device of the group, 00:1f.0, and only that device's reserved
> regions are carved out of the IOVA space. As a result, the RMRR range
> stays allocatable although it is identity mapped in the domain. AHCI
> then gets IOVAs inside the RMRR, which shows up as
>
>   DMAR: ERROR: DMA PTE for vPFN 0xf1f80 already set (to f1f80003 not 1671=
19001)
>
> on older kernels, and as failed FPDMA commands with "Emask 0x40
> (internal error)" on newer ones, with silent data corruption under
> write load in both cases.
>
> intel_iommu_get_resv_regions() already reports RMRRs for every device
> downstream of a PCI bridge. Do the same for the functions of a
> multi-function device on the root bus that share an IOMMU group, and
> hence the default domain, so that whichever function initializes the
> domain reserves the RMRR. Compare the IOMMU groups rather than test
> ACS as pci_device_group() does, since ACS quirks may sleep and the RMRR
> scopes are walked under rcu_read_lock().
>
> This covers devices present at boot, where bus_iommu_probe() adds all
> group members before setting up the default domain. Handling
> late-joining devices dynamically attaching to an already initialized
> domain will be addressed separately in the core.
>
> Fixes: c588072bba6b ("iommu/vt-d: Convert intel iommu driver to the iommu=
 ops")
> Cc: stable@vger.kernel.org
> Reported-by: Peter Nouza <pe3cek@gmail.com>
> Closes: https://lore.kernel.org/r/CAGvcwsDdKSZe0reeuT0eQabaSbM6+KAfwFimxi=
qhvKrjD2nQeg@mail.gmail.com
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=3D221713
> Suggested-by: Robin Murphy <robin.murphy@arm.com>
> Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
> ---
>  drivers/iommu/intel/iommu.c | 33 ++++++++++++++++++++++++++++++---
>  1 file changed, 30 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
> index 5a2e705a2f2e..058f2108688d 100644
> --- a/drivers/iommu/intel/iommu.c
> +++ b/drivers/iommu/intel/iommu.c
> @@ -409,6 +409,29 @@ is_downstream_to_pci_bridge(struct device *dev, stru=
ct device *bridge)
>         return false;
>  }
>
> +static bool is_root_bus_func_sibling(struct device *dev, struct device *=
rmrr_dev)
> +{
> +       struct pci_dev *pdev, *rmrr_pdev;
> +
> +       if (!dev_is_pci(dev) || !dev_is_pci(rmrr_dev))
> +               return false;
> +
> +       pdev =3D to_pci_dev(dev);
> +       rmrr_pdev =3D to_pci_dev(rmrr_dev);
> +
> +       if (!pci_is_root_bus(pdev->bus) || pdev->bus !=3D rmrr_pdev->bus =
||
> +           PCI_SLOT(pdev->devfn) !=3D PCI_SLOT(rmrr_pdev->devfn))
> +               return false;
> +
> +       /*
> +        * Compare groups rather than test ACS, as ACS quirks may sleep u=
nder
> +        * rcu_read_lock(). At boot, all group members are probed before =
the
> +        * default domain is set up.
> +        */
> +       return dev->iommu_group &&
> +              dev->iommu_group =3D=3D READ_ONCE(rmrr_dev->iommu_group);
> +}
> +
>  static bool quirk_ioat_snb_local_iommu(struct pci_dev *pdev)
>  {
>         struct dmar_drhd_unit *drhd;
> @@ -3533,17 +3556,21 @@ static void intel_iommu_get_resv_regions(struct d=
evice *device,
>         for_each_rmrr_units(rmrr) {
>                 for_each_active_dev_scope(rmrr->devices, rmrr->devices_cn=
t,
>                                           i, i_dev) {
> +                       struct device *type_dev =3D device;
>                         struct iommu_resv_region *resv;
>                         enum iommu_resv_type type;
>                         size_t length;
>
>                         if (i_dev !=3D device &&
> -                           !is_downstream_to_pci_bridge(device, i_dev))
> -                               continue;
> +                           !is_downstream_to_pci_bridge(device, i_dev)) =
{
> +                               if (!is_root_bus_func_sibling(device, i_d=
ev))
> +                                       continue;
> +                               type_dev =3D i_dev;
> +                       }
>
>                         length =3D rmrr->end_address - rmrr->base_address=
 + 1;
>
> -                       type =3D device_rmrr_is_relaxable(device) ?
> +                       type =3D device_rmrr_is_relaxable(type_dev) ?
>                                 IOMMU_RESV_DIRECT_RELAXABLE : IOMMU_RESV_=
DIRECT;
>
>                         resv =3D iommu_alloc_resv_region(rmrr->base_addre=
ss,
> --
> 2.53.0
>


--
