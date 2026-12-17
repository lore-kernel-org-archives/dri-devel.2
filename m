Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5657D606A32F
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlHJ3HgY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B52A610EB04;
	Thu, 17 Dec 2026 09:29:46 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB42A112E90
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:29:40 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so261585f8f.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 01:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797499779; x=1798104579; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mqtGiL90JePCfqvqWV4bIiskAv6iegj00SEpvhex7j8=;
 b=qlHJ3HgYco/13ML11gvh+dKbq554O1uFtPcYwLbRPaO/xOx6zzj6SKj7M5CP5XSjoh
 OMhKpxW0h7gJ565TrmKwxro2RQfEywoc1TWflPMtovOFg41PXve+le9yQWWjT2E2X0Kn
 wQY32eOFGtYuKgnjHjB3FdOw0drvUYM5dq/UrcgdAAtZtyNYVwVfhPEx44QgVVXJ4dug
 JoQcFGF9v9tAs3YmXEPZ9DRUI91c+8W1vLUO3Qy5tqqkY/9kbvy2RtsiN7jOqnbKY2bA
 mSGgzet5d+a7nK4kb7pGdTxqhCfhnTeR9bxYF1oOQr2f6utZAGyXQbVnlFyjSyOmpal9
 1/Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797499779; x=1798104579;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mqtGiL90JePCfqvqWV4bIiskAv6iegj00SEpvhex7j8=;
 b=Ql0YLGjBrNg1VQlxzM7auHgPoG1Sq3QmDJH5g2HxYsSZip9xOH9gYhP68AHrnrSRAj
 rG+CvgQuzkl12wOx8JTQaJJecercE9Pmy3eP3SLabAMhZ7V5csBWiJYsJcWTDbcd1luu
 DAUpCKCyw371FKborUnofLPu84slSoJHr2sCrF6mQrQdI/WTfNSVKkQDrgwRu8cn1HUj
 heqpheK+FjNfFqX/a9zXUA1LRZSG35OqA48AAtUvx8RGnhFO8Xd/cKSPpfQub6tKagP3
 77fvSqcLFaTg2PaTGBGWgUxdVggPBgiiMjTsV4bYuJ+6pecZ+6RtZuA+k7kyTb/wGxga
 5Ifw==
X-Gm-Message-State: AB4q+uFhXiv+shZZ6nFvYmIKOlVlGVgmEhusTizVyklNOBiXLPlE3VBj
 SXv2qg3ENkIPo55QlpQpj0vnKC7feo05UKCoekmdnEfU2akf8Ik1ndJe
X-Gm-Gg: AZFdTZdyox9cpMUXCf8pyFBwbVxtQDveikm2PsJ+WCsPTL2Vd80ErGbDciExdRP52fM
 nBWhagIbAzpAqBSC/ylr6xxoH7rhd3U/bEQ1xaKxalOqZvw/B2icqhG5Nxu+Gg0FbQLjFxCzPHr
 +y3MGTn5Rgp25kk2AsayFC8g1rTDP5BpBHU4lFecT5P1o+oDswgx95Brdymqa0OH14Qt3l7G7PD
 oSGhxi6cAfi6PH0U/jjXaqRTi7iXTokCbnIQxMh2LpyKU+5UxSnwlbzVlQ7m/R0pDAN97zEn1Gn
 Nq2g65I4eWCY1U1AvUL95hhfmYP6PBdkyIu4JfL70CbPgOOidsYZOE0CSxifM/Cuw1oHCGKtaPq
 WoK8Uln4oT+SDdmUqMpJjotcwuKgUUIj4A8wcUkd9S13vDkSHbt/sqgwSk+JtINqA2MffsxI8ar
 azLkHk7Qbb+aQSypXrjUWJz/Xla8ezgpmBpdpkfSBsqL/WmPr0uW0PDik71MBP0u2ZE6ZmTKDZM
 V123PDg7IfluGA5DcC7TlOrMHWJMAxkSVX85VnLFfnl6hpMs03WiEAt+MxsRJkL9gH79Pq60wBd
 /U7l3JFFAlYHDoGJd0svEQJkOTKtrEBqlK31tBUDlTqg7lzy3M+nD9F9VVYM
X-Received: by 2002:a05:6000:1a86:b0:4eb:65e7:b4c1 with SMTP id
 ffacd0b85a97d-4ec1a883b3bmr2175201f8f.6.1797499778870; 
 Thu, 17 Dec 2026 01:29:38 -0800 (PST)
Received: from [172.28.226.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec9c60c76asm550103f8f.6.2026.12.17.01.29.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 01:29:38 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mairacanal@riseup.net>, 
 =?utf-8?q?Jos=C3=A9_Exp=C3=B3sito?= <jose.exposito89@gmail.com>, 
 Oarora Etimis <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261207090522.12675-1-oaroraetimis@gmail.com>
References: <20261207090522.12675-1-oaroraetimis@gmail.com>
Subject: Re: [PATCH v2] drm/vkms: widen the packed pixel offset to size_t
Message-Id: <179749977379.46679.3009312190896659088.b4-ty@b4>
Date: Thu, 17 Dec 2026 10:29:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 07 Dec 2026 10:05:21 +0100, Oarora Etimis wrote:
> block_y * block_pitch can exceed INT_MAX and make the offset negative,
> which reads in front of the buffer. Use size_t for the block pitch and
> the offset.

Applied, thanks!

[1/1] drm/vkms: widen the packed pixel offset to size_t
      commit: d5e920f93daaafb80aa52a2b915e7c722705de71

Best regards,
-- 
Oarora Etimis <oaroraetimis@gmail.com>

