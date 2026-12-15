Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C283A606A338
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 05:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Ir4/Rf5i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3358310E723;
	Tue, 15 Dec 2026 05:52:01 +0000 (UTC)
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
 by gabe.freedesktop.org (Postfix) with ESMTP id 20F9510E723;
 Tue, 15 Dec 2026 05:51:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-ID:In-Reply-To:References:Content-Type:
 Content-Transfer-Encoding:MIME-Version; bh=WmqIqLzw/uxdsD5g8FeRv
 Jbn10lbzfd3kUVSZ7CTOAo=; b=Ir4/Rf5ic3F+p/Lvkb7FO/P67iIGbE2L97eyj
 1T+lAND3AoS8DZukOz3Ht253eQzoc++KvDFm0VrMY84swNflWMrqMnZH7cefQbaM
 joMdG3Ow7A0YmdPJXBjwJU9ue3V+no1t/eKXcSA/R+289L+AitRGFhcJP+D2bsoN
 88K3Es=
Received: from [127.0.1.1] (unknown [114.214.190.185])
 by mailimap2024 (Coremail) with SMTP id 3pYKCgD3bzR11SBrfQllAQ--.258S2;
 Tue, 15 Dec 2026 13:51:49 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, konradybcio@kernel.org, lumag@kernel.org,
 abelvesa@kernel.org, Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>
Subject: Re: [PATCH v7 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
Date: Tue, 15 Dec 2026 13:51:48 +0800
Message-ID: <179731390898.2248249.1404454949053631449@mail.ustc.edu.cn>
In-Reply-To: <20261215-married-asp-of-artistry-bc5aed@quoll>
References: <20261212045832.2974122-1-xiaqinghuan@mail.ustc.edu.cn>    
 <20261212045832.2974122-2-xiaqinghuan@mail.ustc.edu.cn>    
 <20261215-married-asp-of-artistry-bc5aed@quoll>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: 3pYKCgD3bzR11SBrfQllAQ--.258S2
X-Coremail-Antispam: 1UD129KBjvdXoWrJF45GryfKFyrCr4fZF4fZrb_yoWxArbE93
 W2qr4vga93XrWvgw1rKrWavF4jk398ZFykZayFq3WIg3s8GF15Ca4vk39Y9F1UZwsrZr9r
 GF1akF4a9a4aqjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUIcSsGvfJTRUUUbakYjsxI4VWDJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
 6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
 8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
 cI8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
 A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
 w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMc
 vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
 1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4I
 kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
 WwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
 0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
 JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
 IYCTnIWIevJa73UjIFyTuYvjxU2XdbUUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARECB2sgfCUFzQA8sz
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Some platforms provide more than one reset for the MDSS hardware block.

Only SM8750 has a second MDSS core reset (DISP_CC_MDSS_CORE_INT2_BCR).

> Only some? But you change it for everyone. You need to restrict such
> properties per each variants.

The shared mdss-common schema describes one or two resets, and each
variant states its own bound: the other 28 platform schemas set
maxItems: 1 and SM8750 sets minItems: 2.  dt_binding_check passes, and
dt-validate rejects two resets on sm8650 and one or three on sm8750.
This is in the next revision; it is not posted yet.
---
Prepared with AI assistance (pi coding agent); reviewed and edited by me.

