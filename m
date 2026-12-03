Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC97606A32F
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=rl0Ct0b+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CC26112943;
	Thu,  3 Dec 2026 14:38:02 +0000 (UTC)
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
 by gabe.freedesktop.org (Postfix) with ESMTP id 1B2FC10E148
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 14:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-ID:In-Reply-To:References:Content-Type:
 Content-Transfer-Encoding:MIME-Version; bh=BhgVFh0LP/2NLhUJ+ORZc
 Zc0HgFgeN//wgvrumjzfv4=; b=rl0Ct0b+XKvgZ9iGBlRqCQ/uB9Uv9V8q3JJqk
 8nzc+DCCgBewhCw56TVBAlLNriIDfHbZ0WSrhVamDZ9QJ2H30464OFalHsTcf5r2
 iVXmwaKHFOPkzXVHC/7PFefw52Pue35+vC6+cuoDcm6lW8ADGWdjGlDpnqCoYCIE
 Jsmz34=
Received: from [127.0.1.1] (unknown [114.214.181.162])
 by mailimap2024 (Coremail) with SMTP id 3pYKCgAnlCi3fhFrcIMjAQ--.684S2;
 Thu, 03 Dec 2026 22:37:43 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 4/4] drm/panel: novatek-nt36536: reject enable when
 prepare failed
Date: Thu, 03 Dec 2026 22:37:43 +0800
Message-ID: <179630866361.3175134.11453698336357849006@mail.ustc.edu.cn>
In-Reply-To: <9dd703d1-af65-444f-adc1-e07fc281a5d7@linaro.org>
References: <20261202090911.3987891-1-xiaqinghuan@mail.ustc.edu.cn>    
 <20261202090911.3987891-5-xiaqinghuan@mail.ustc.edu.cn>    
 <9dd703d1-af65-444f-adc1-e07fc281a5d7@linaro.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: 3pYKCgAnlCi3fhFrcIMjAQ--.684S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Gr17XFyxWr1UJrW7trW8WFg_yoWxZrbE9a
 y0qw17W3ZFqFsrZ3ZrCw4jvr4UCr18Aa4qy340vr1Syr13GrZrWr4kWa1Fka4xGa90k3s8
 J3Z8Aw4jg3sF9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUIcSsGvfJTRUUUbs8YjsxI4VWDJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
 6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
 8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
 cI8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
 A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
 w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMc
 vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
 1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8Jw
 C20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAF
 wI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjx
 v20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2
 jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43
 ZEXa7IU84v3UUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREKB2sQqiJ67AAUss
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil,
You are right, and I am withdrawing 4/4. Patches 1/4 to 3/4 are unchanged
and can be picked up as they are.

For the core side: drm_panel_prepare() is void and returns early when
funcs->prepare() fails, and drm_panel_enable() then calls funcs->enable()
regardless, with panel->prepared still false. The fix is to keep the
failed state in the core and not enable the panel afterwards.

I will write that as a separate change against drm-misc-next, after going
through the in-tree callers of drm_panel_enable(), and post it on its own
so this series is not held up by it.
Regards, Qianhui
---
Prepared with AI assistance (pi coding agent); reviewed and edited by me.

