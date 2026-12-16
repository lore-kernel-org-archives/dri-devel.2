Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B4C1606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=bHLMupzl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8551010E95C;
	Wed, 16 Dec 2026 09:51:46 +0000 (UTC)
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
 by gabe.freedesktop.org (Postfix) with ESMTP id B0C9110E95C;
 Wed, 16 Dec 2026 09:51:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-ID:In-Reply-To:References:Content-Type:
 Content-Transfer-Encoding:MIME-Version; bh=N3vcqH86EbUbbkswFYNHd
 2bid/MJhQ2lO0EMMexQEmw=; b=bHLMupzl3EK7heo2n/+8VOJ5BQQxp1omlSaLf
 cAe3MWOUd8PMAyFXP5+VD7/g4agEQ9HzNNElUDlYrqJfU22yK77trHeew8/7P8+g
 ZU3wX8gAfuLzDMFJb65QunD8uKW0hXJ6N6qgxj4zIzRX6tn2je1LTTQQ0aWmaj+N
 QbDuOU=
Received: from [127.0.1.1] (unknown [114.214.190.185])
 by mailimap2024 (Coremail) with SMTP id 3pYKCgAnlSknXyJrfMVsAQ--.149S2;
 Wed, 16 Dec 2026 17:51:35 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, konradybcio@kernel.org, lumag@kernel.org,
 abelvesa@kernel.org, Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>
Subject: Re: [PATCH v7 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
Date: Wed, 16 Dec 2026 17:51:35 +0800
Message-ID: <179741469512.1556162.15541583598991212667@mail.ustc.edu.cn>
In-Reply-To: <f83e5041-33f5-4446-a9c1-29cfea9c6265@kernel.org>
References: <20261212045832.2974122-1-xiaqinghuan@mail.ustc.edu.cn>    
 <20261212045832.2974122-2-xiaqinghuan@mail.ustc.edu.cn>    
 <20261215-married-asp-of-artistry-bc5aed@quoll>    
 <179731390898.2248249.1404454949053631449@mail.ustc.edu.cn>    
 <1922ae41-1f04-44d0-9f66-a8481670cc27@kernel.org>    
 <f83e5041-33f5-4446-a9c1-29cfea9c6265@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: 3pYKCgAnlSknXyJrfMVsAQ--.149S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
 VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYl7k0a2IF6w4xM7kC6x804xWl14x267AK
 xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
 A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j
 6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxV
 W0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAa
 Y2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4
 A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY
 1x02628vn2kIc2xKxwCY02Avz4vE14v_GFWl42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxV
 Aaw2AFwI0_Jw0_GFyl4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWU
 GwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI4
 8JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4U
 MIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I
 8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU4189DUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREDB2shzaUf6wA9s-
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

> Really, where? I see no such code.

In v8, which is not posted yet. mdss-common.yaml allows 1..2 resets; the
other 28 platform schemas add "resets: maxItems: 1" and
qcom,sm8750-mdss.yaml adds "resets: minItems: 2".  My earlier reply
described that revision before it was sent.

> Not mentioning that I cannot even check as you did not bother to send
> the patch to all maintainers.

v7 omitted Rob Herring, krzk+dt, Conor Dooley, David Airlie and Simona
Vetter from Cc.  v8 includes them.
---
Prepared with AI assistance (pi coding agent); reviewed and edited by me.

