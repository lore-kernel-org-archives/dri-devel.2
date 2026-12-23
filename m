Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008DD606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=ee5oqLeF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wCt+AzRT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D7E810E05B;
	Wed, 23 Dec 2026 09:25:33 +0000 (UTC)
Received: from fout-b3-smtp.messagingengine.com
 (fout-b3-smtp.messagingengine.com [202.12.124.146])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CA3D10E05B
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 09:25:22 +0000 (UTC)
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
 by mailfout.stl.internal (Postfix) with ESMTP id 40A781D00304
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 04:25:21 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-02.internal (MEProxy); Wed, 23 Dec 2026 04:25:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
 h=cc:cc:content-transfer-encoding:content-type:date:date:from
 :from:in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm3; t=1798017920; x=
 1798104320; bh=ca2yDvpf6l/vnPZwUSpegeF499iQjK1DL0/zcmGdFZY=; b=e
 e5oqLeFLvFDvV5VxIOAqL3hcA/jcSDUTWwpcLUJ5WU11eiJL5xbdG27bhT0gqhsg
 taTL5b0Q2xzUpYFp5/v8YVs72bLI9VcyWghDPpu1fWwa67KJyghr/+KDJNluF9qP
 dR/V6LHzx2UpZFIVoststmbifJx9g5zWDceQ7T47g+lxQse5bsSMg03+752DbHIJ
 XNoZYE3hYJGmNwAQrjWbe6TIKh9oTY8f9Qx/QXppQUYgOUheICAGhw2ggrV69ni6
 dHFP/+rqw+V52sOn60N8f2EdpdR/WYr6Kgj23Koom1l2zRF4UJ5xDiM+DRTJPap5
 Zrf0KmrItwQ4BV//rIxFA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm1; t=1798017920; x=1798104320; bh=c
 a2yDvpf6l/vnPZwUSpegeF499iQjK1DL0/zcmGdFZY=; b=wCt+AzRTpSWpsNKEV
 sUsnmkuUe25qHvapBF6J1o4cQtBGpKQRxkvA985smAiyTV7Ar6nxdU0V3gUOhNcA
 M8rQmxMlPAMEXUiEjTNBtoiCm5Ndxa856dYEi4o3aNJ6kNGg1NZY6qKcX3AQem8e
 L65E5veUdjXxx3Mq8+Ui6mLDs+YwXZ6XqwGNn2B2tbKcaxNnc8uFFgD/J+n2clLS
 zyl0vqMADXMKZCQ/YcE3rD+iR1DRliOhFgzi0S0/iDB1JxwUR8pKyV7HMy/KoYXo
 sxHWpnRWFmj8Wu23uW3bwTz8ARKUgyuz7+kSynjV0DyG6nDeuiS0y34Qh9iIHeGp
 2aBeg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798017920; d=gahingwoo.com;
 mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm3:rsa-sha256:PB2V9PVwNkj3A9xOn6y83NKhlnbQ7S0r1TLnFz8Csc1vCbq
 k8++XcFg5xVYmZF9fmVPAL70B5ZW0FYqYUnp+xw8nQazDs0Bl4qPzXA64oxU4sDy
 6Uc3Ix5J6OUqIDeISDRdjpWdzLeqElD0RUw29sjng6SHMK6OaRBKZL4T2w7jI0Jd
 a3vGUC/W3jXC0NlKVnmKmiUGVzXnyq6Svj0wsMNVW8fnYihGJeSJNNdUiRSjdnMe
 MYxHnGzth0X0hTUA2ZO8HpQLlS8zQHeaZKc6WMH7VXucq05fiWz0DZ0BmZ4ssHRA
 BQYnrIAYWbep4y/e16zXIbw5kyRhoEOWrji//+Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=11;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:ZxyLhL7fyMjfnRFMoppk2+GUHBn1pT/PfncA4lvTY90=:ca2yDvpf6l/vnPZwUSpegeF499iQjK1DL0/zcmGdFZY=;
X-ME-Sender: <xms:f5Mra2euPJpZK1h2D84lEJDXrF9TPflZY8Dxw-n9PzyeS5g38mx82w>
 <xme:f5Mra8KKv5L_1E1Xr_1BXMpaRT1hePyXKA7z2HbJ3mooZwRSOw_shzLf78RKsz_AA
 DOuKSocs4XEZuadgYe732hFlTcRWoACxFNfJaSNle-2zJv-LmsmdJh7>
X-ME-Received: <xmr:f5Mra9r88XsJwxS7eK-Fjm7PixyNA_B7i_QGSL3IxoagXhL_vzKrNuvFug5Hftb86CTrOYXkSKC88iUoEZhNVRxo6LvDTsRapPwRg2SECg>
X-ME-Proxy-Cause: dmFkZTE5GaQ6vofPyY9/gsit4/e9DGSusOUwad6DxCBA8UCeFgFKTXNjPl67dbVELaP0lL
 j9a4WXXcaxFWaFi/eLAufX5SVeaDBJ46CU3eHf58023LnlvovPideSx+FZqIABnKGLwuDy
 JTobohpG+VN6B1zKJAlZCtz9Yb/QykWoZP52Mj7VCLmoojFRmMwwGFEEF0L5p7jvfpIBMV
 3SLxUuVPsxL+GxLg2Fnj0c9NSjsnR2ndEerS/NPGxHST7E3KCMo2xRcvNNPTcDtClhFD21
 tX0OKejQ9PRtzSM2ZUuRFY4y8mkLp/h/wivSIIGnL5EKMG4YZcF3roErfToXIGdqfyu0ke
 LMHLwjCJ4oFznUO2oMctSqsLlnoLcKXIrb3qJkRDCEKiW20cOtUJ7fQP4cv3QrEj91OUkB
 vufsFgftAc/oKyGMg8ezgpxW4HgEZCtAc4sn5PmMMSFZpzsHjrnMJ6qsfnr2mB0zcnirfM
 T9PBq0fBQDXrzN6Zs9X+v6947E/nbAV4Y+MP05Zvk7mW9VOKxbIYD14BB4cHDRK+VLpf+i
 Y2InbZrP+KxEIpwe6USPf/D5HaquZv02HwXQ8yKhdFvN39JZW/ZvXYw1iTvncZq8agdBd0
 MsrNMp79rz8sFr8w7Mc1hrBQ6W9bz1bAbB4asJsSJPjlm0Hfn3SqhwwDW7RA
X-ME-Proxy: <xmx:f5Mra6Vd0na-cHhSYeTXousS9LPcWvO1MpEHR8ZHd9oz5bRR3FwpPg>
 <xmx:f5Mraw3Qjw5VzcpKnzZyR7O_V4Mdoe_qEO5ZA0L2-xAJoViefB-EDA>
 <xmx:f5Mraz3fSxc8Tvt2OZhVvGJeFC7_7GTg0HKeurTDfguE3yuOq-twSg>
 <xmx:f5Mra3n6uRJ16CNf1_opwkd9WOxMpD7E-PO0kNL1PDUWHxSTBZxs6w>
 <xmx:gJMra6Fgaf5lmFeLvHFhlEb5_hzDsER6FuQEbKn1l2O0j-bj9t674phG>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 04:25:15 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: Jiaxing Hu <gahing@gahingwoo.com>, Dragan Simic <dsimic@manjaro.org>,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>,
 Heiko Stuebner <heiko@sntech.de>, Oded Gabbay <ogabbay@kernel.org>,
 Joerg Roedel <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>
Subject: Re: [PATCH v13 02/05] arm64: dts: rockchip: rk356x: Add the NPU and
 its IOMMU
Date: Wed, 23 Dec 2026 22:24:52 +1300
Message-ID: <20261223.reply-v13-dt02-rk3566@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222134443.120120-3-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
 <20261222134443.120120-3-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Midgy,

On Tue, Dec 22, 2026, Midgy BALON wrote:
> The RK3566 has an NPU too and works with this driver (verified by
> Jiaxing Hu on a TaishanPi 1M), but its MMU is a v2 revision using the
> generic rockchip,rk3568-iommu compatible

My test does not show that. I only said which compatible the board uses.
It has 2 GiB of RAM, and below 4 GiB the v1 and v2 page table entries
are the same, so it cannot tell the two revisions apart.

Unless someone at Rockchip says the RK3566 NPU MMU is different, please
drop that sentence and the "must not move to the shared
rk356x-base.dtsi" comment. As it stands, the RK3566 gets no NPU node.

Jiaxing
