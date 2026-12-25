Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798169197;
	b=UzeGa6Vc036DXoLU9spEj8qkGe6G60cU4JA5Oo8uQIh/yJl5gxXywKV5K8Tt8mm3NfvT
	 BXYeVOT+0WNQ4HjjvDnvNKZAeqHgQFX4hk/S9RljOSRMtLddj7RAGe1zR0osK6bBIeNWT
	 84XVw+MLP7t0WP++W9fXSeKEcFT7f8Inl7/JdRmyJFSWy1N90qnuaKyHnHqIGNwvcS9t8
	 86VBUQiSD6QFIAfThrTYd844CM3fBexcSsobGCcNBLc29SI9IB0jlmiUead4YbTZixTJ9
	 sIZMPxoe02TyRJO9SmYS0WyUTSulLgPQUb0nWrPGMYjnrLNUZeIE+npRl5oejg9gTzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798169197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=eu8OcNAIobQUZicjbRB3DJC06VZca5mrHtXTBDqInXw=;
	b=QjYvC2yjAN3jxb+hq4w30Nlhl8Rie8kUIm3Fo0CAlJw0oPJ3R4DsEpViJq7KhAyNqo/h
	 ZfUhHlA6yJYKET4GDExf0o4vHwWuUlLw9WFXFiK4FibaXDn5MN4ZRdhy20zvPOyMrBXLq
	 OLK1lR2YyJ6AdzjR/cEyrxAR1asaw8pZeu6TTrW1gkbex8ZqkDecfWroycpQeWIy9I4dO
	 IIrx55jlrny6Slqiaz21kxZy4Rxe174BHQRdLlYgkcT96bGHws3Y06kAuFZnro7rAm7jc
	 sbVOtue934DUmJmilpC/dNEx56Z5lXrHfA1Ykrh6ZqCHNWbM0sKcGyGDfpHDYAedl9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=rQoW98C7;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D29B606A31A
	for <iommu@lists.linux.dev>; Fri, 25 Dec 2026 03:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D29B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=rQoW98C7
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jwWNh6b54z4yjjF;
	Fri, 25 Dec 2026 11:26:28 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798169188;
	bh=eu8OcNAIobQUZicjbRB3DJC06VZca5mrHtXTBDqInXw=;
	h=Date:From:To:Cc:Subject;
	b=rQoW98C72t62nS/tUBcjpIHhv7VNfu/HCSrdyjlVnG6j9MgFJZ74G0qdtU8D4AYPj
	 xLT8WmOOzS9T5dLCcxc0AV1cgNEe0o2LbTVXiyytTsGGbzMewx6eZAWsT3XQw8HpNt
	 uWVoHQ4kscgl1rfIDdE8pkzrVBAe2kyiyoBgMFzbDfrNsZ/SLKwV77E8sQ7/U2ccxv
	 iauZ9z0qiLh5rOiDDO73HOoHmhtJkOR4UOebJndlMJ+wvWomqAV53ze2D+UhwJyRb+
	 kZovVdk1EGn+f728VJt8hB0Nzae0f8Ecj3ErDNUWzLbwaB0z7AsPohDh0cdOjqYIVJ
	 hYHgh0EIOjptg==
Received: from szxlzmapp02.zte.com.cn ([10.5.231.79])
	by mse-fl2.zte.com.cn with SMTP id 6BP3QJQi069377;
	Fri, 25 Dec 2026 11:26:19 +0800 (+08)
	(envelope-from zhang.cheng35@zte.com.cn)
Received: from mapi (szxlzmapp02[null])
	by mapi (Zmail) with MAPI id mid17;
	Fri, 25 Dec 2026 11:26:20 +0800 (CST)
X-Zmail-TransId: 2b046b2de25cec7-668fd
X-Mailer: Zmail v1.0
Message-ID: <20261225112620890x98Udt9o-aXVkltI85Ttz@zte.com.cn>
Date: Fri, 25 Dec 2026 11:26:20 +0800 (CST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
From: <zhang.cheng35@zte.com.cn>
To: <zhangzhanpeng.jasper@bytedance.com>
Cc: <robin.murphy@arm.com>, <pjw@kernel.org>, <palmer@dabbelt.com>,
        <aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <guoren@kernel.org>,
        <david.laight.linux@gmail.com>, <wangruikang@iscas.ac.cn>,
        <zong.li@sifive.com>, <cuiyunhui@bytedance.com>,
        <yuanzhu@bytedance.com>, <iommu@lists.linux.dev>,
        <linux-riscv@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        <tomasz.jeznach@linux.dev>, <joro@8bytes.org>, <will@kernel.org>,
        <zhu.chaomin@sanechips.com.cn>, <li.hao305@sanechips.com.cn>,
        <wu.yong11@sanechips.com.cn>, <tan.hu@zte.com.cn>,
        <jia.yunxiang@zte.com.cn>, <dai.hualiang@zte.com.cn>,
        <liu.wenhong35@zte.com.cn>, <xue.lei1@zte.com.cn>, <jin.qi@zte.com.cn>,
        <liu.qingtao2@zte.com.cn>, <zhang.cheng35@zte.com.cn>,
        <ye.zhihao1@zte.com.cn>, <lv.yating@zte.com.cn>, <he.yilin@zte.com.cn>,
        <song.yuna@zte.com.cn>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2M10gaW9tbXUvcmlzY3Y6IFVzZSAzMi1iaXQgTU1JTyBhY2Nlc3NlcyBmb3IgNjQtYml0IHJlZ2lzdGVycw==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BP3QJQi069377
X-TLS: YES
X-ENVELOPE-SENDER: zhang.cheng35@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Fri, 25 Dec 2026 11:26:29 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2DE264.000/4jwWNh6b54z4yjjF

Dear Zhanpeng Zhang

Hi，

Why does the patch remove 64-bit access ? We suggest that adding two 32-bit
accesses support as an optional workaround while preserving the existing 64-bit
access, rather than removing them.

1. In issue [1] ,Ved Shanbhogue pointed out that "Software may access a 64-bit
register using either a 64-bit access or two 32-bit accesses. This choice is available
to software; it is not an implementation option for hardware. Hardware must support
a naturally aligned 64-bit access to a 64-bit register." However, this patch removes
all 64-bit access , which is inappropriate.

2. The original RISC-V IOMMU driver uses 64-bit access functions by default.The
two 32-bit accesses should be a KCONFIG option or vendor specific switch. ARM
added a workaround for two 32-bit accesses rather than removing native 64-bit
access [2] .

Above all，we suggest that adding two 32-bit accesses support as an optional
workaround while preserving the existing 64-bit access, rather than removing
them.


[1] https://github.com/riscv-non-isa/riscv-iommu/issues/765#issuecomment-4742941894
[2] https://lore.kernel.org/all/20200715070649.18733-3-tn@semihalf.com/

Best regards,
Zhang Cheng
