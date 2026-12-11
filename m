Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99628606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=dSQfA6yE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 118C210E2A4;
	Fri, 11 Dec 2026 11:32:38 +0000 (UTC)
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
 by gabe.freedesktop.org (Postfix) with ESMTP id 4A73310E860
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-ID:In-Reply-To:References:Content-Type:
 Content-Transfer-Encoding:MIME-Version; bh=OXc/lI/quuekNTUjBO3TV
 KRS/yzkIneF2BlRIsUuKmI=; b=dSQfA6yEHvmI47TdaLD8Jnx8/eUM8YpZIlw3D
 UO8skG92c/EVJgMXQXuQ3iqCPclOreVKLCYy+RRt8NclykMbLlJ3S4zbObdym23v
 DN8z2zY8AhfLwOMAq3+/mw2eHE66P6kPXa8PO4oJ3Hr7SsnW1m18E/YkzA3ns6uN
 pxPbgU=
Received: from [127.0.1.1] (unknown [114.214.195.61])
 by mailimap2024 (Coremail) with SMTP id 3pYKCgB38DRL3xtrzc5RAQ--.892S2;
 Fri, 11 Dec 2026 19:32:27 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH v6 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
Date: Fri, 11 Dec 2026 19:32:27 +0800
Message-ID: <179698874774.1667666.4741266810995192716@mail.ustc.edu.cn>
In-Reply-To: <baa0c715-db59-4eb9-bc03-84cfd8a06a76@oss.qualcomm.com>
 <3553aab1-13e3-4282-a3e4-74ab9541a3a1@oss.qualcomm.com>
References: <20261202090933.3989092-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090933.3989092-2-xiaqinghuan@mail.ustc.edu.cn>
 <baa0c715-db59-4eb9-bc03-84cfd8a06a76@oss.qualcomm.com>
 <20261202090933.3989092-3-xiaqinghuan@mail.ustc.edu.cn>
 <3553aab1-13e3-4282-a3e4-74ab9541a3a1@oss.qualcomm.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: 3pYKCgB38DRL3xtrzc5RAQ--.892S2
X-Coremail-Antispam: 1UD129KBjvdXoWruF4xCr1DCF4kWrWfuw4fGrg_yoWxuFb_XF
 17Cr1rG3WSqanxZrn7Gr1fX3yIvFWqqa48Z3y8tF10y3yIvF15uas8uFZxZw1q9ayFkFyD
 uFnagF93Aw1IvjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUIcSsGvfJTRUUUbxxYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I
 6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
 8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0
 cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z2
 80aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
 zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx
 8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14v26r126r1DMxkIecxE
 wVAFwVW8KwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F4
 0E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1l
 IxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxV
 AFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j
 6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxU4E
 dgDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARESB2sbNiRC3QBRsp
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

1/3: the INT2 sentence is wrong.  What that reset is, the commit message
of the same patch already states: DISP_CC_MDSS_CORE_INT2_BCR, the second
MDSS core domain in dispcc, described there by its own GDSC
(mdss_int2_gdsc) and clock family (disp_cc_mdss_mdp1_clk,
disp_cc_mdss_ahb1_clk).  v7 makes that item read "second MDSS core
reset (DISP_CC_MDSS_CORE_INT2_BCR)"; if Dmitry knows the block under a
different name I'll use his; the reset we assert does not change.

2/3: the call is on one line now, 84 columns with the tab counted as 8.
Both land in v7.

Assisted-by: AI language model for drafting; I edited the text and
checked the register names, the decisions are mine.

Qianhui

