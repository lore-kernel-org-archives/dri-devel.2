Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B1C606A33F
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ODV0Gm94
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3797112D9F;
	Fri,  4 Dec 2026 09:05:16 +0000 (UTC)
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
 by gabe.freedesktop.org (Postfix) with ESMTP id BC569112D9F
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 09:05:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-ID:In-Reply-To:References:MIME-Version:
 Content-Transfer-Encoding; bh=XdOZo5ld26J9xqwjEiWztjwIwtY6vNRvgF
 jdHM2j6ig=; b=ODV0Gm94i9b9kHmsTGC/bh35V6BthqbrzbFUKIEXjzSYGB/JO5
 PaX9vze7SxUpanOhcASh8/5bfQYOetVR0pPE/1488aAUr0Xw93plwr+mB1KiybRe
 b0YXJlQJ3eMth9u7cau7GAeqjbc89PJ6veVDN4ZtcC0/GVDhNd2F3vyD0=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.180.187])
 by mailimap2024 (Coremail) with SMTP id 3pYKCgBn8kY7ghJrcnAoAQ--.373S2;
 Fri, 04 Dec 2026 17:04:59 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] drm/panel: skip enable after a failed prepare
Date: Fri,  4 Dec 2026 17:04:59 +0800
Message-ID: <20261204090459.1019182-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-249081@kernel.org>
References: <20261204040332.175830-1-xiaqinghuan@mail.ustc.edu.cn>
 <sashiko-outbox-249081@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: 3pYKCgBn8kY7ghJrcnAoAQ--.373S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Jr1DurWkurW5uFW5Aw4UXFb_yoWkCFX_u3
 4UW3WUXa18GFWUt3W3Kw1kKrsI9Fs5CF98uay0vFsIyry8AFs7Gwsavas3u39rGwsrCrWq
 vF1kZa4Y9r13ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUIcSsGvfJTRUUUbIxYjsxI4VWDJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
 6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
 8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0
 cI8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
 8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
 64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
 Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_Jw0_GFyl
 c2xSY4AK67AK6r4fMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I
 0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWU
 tVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcV
 CY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAF
 wI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa
 7IU8pnmtUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREKB2sQqiJ67AA7sD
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

Hi,

disclosure first: I draft these mails with an AI assistant and edit them
myself; the content, the measurements and the decisions are mine.

Thanks for the review.

- [Low] "overly broad locking claim": correct, the claim should be scoped to
  the four drm_panel helpers. Four panel drivers still read the flags without
  follower_lock (panel-anapass-ana38407.c:228, panel-samsung-sofef00.c:179,
  panel-synaptics-tddi.c:59, panel-samsung-s6e8aa5x01-ams561ra01.c:768, all in
  the backlight ->update_status() path). The message should not claim more
  than "the four drm_panel helpers".
- [Low] stale follower_lock doc: correct. include/drm/drm_panel.h still says
  only "Lock for followers list." while prepared/enabled/prepare_failed are
  now documented against that lock.

The [Medium] race reported on v2 is addressed in v3: the four helpers take
follower_lock before looking at the state, so a concurrent prepare can no
longer leave prepared && prepare_failed behind.

Would you prefer the two doc/wording fixes as a v4 respin of the single
patch, or should I keep them for a follow-up? I have not sent a v4.

Regards,
Qianhui

