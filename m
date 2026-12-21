Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 089F0606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hgyRAiD9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 631E510E96E;
	Mon, 21 Dec 2026 13:43:07 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24B4810E96E
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:43:01 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bdc862b885so5353235e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797860579; x=1798465379; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=drSenmehJwJv4n6qj8RrMQNV0LqnwAdR0t/SnyFEk0A=;
 b=hgyRAiD9b+x1ArVkYGZh+u6SgVwC2rPk097nRkhnIXMmuijcH+xOzqSygryZE9M9Mv
 IdeCwN+HLYC2PWWbybfUcGr95VaLsQ0VXB1pQVxR8bdCjYyZABURafY6aApbVXdnP3D6
 MxtZmHxPP0ILbDg0/xn/1PmkiUwkW7RGGORB57qK6VID1g5fOt/rkMoiyWx3uIgXywLN
 xNWnfoqagOwUrluqy6qpsJMcQJzD4sF32h5jVFoOamCGTjQu3TffKpf9YYNOdTZfrWYf
 aBpXes8PpFZnW3DMEIfe6btdPSNi6+dgNqDQx32uR4i06J/uOwKKvLC5DYw/KekUrU5h
 BBuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797860579; x=1798465379;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=drSenmehJwJv4n6qj8RrMQNV0LqnwAdR0t/SnyFEk0A=;
 b=CFLajaY3RKTGa12ULYeViYf1whDPTqh6YPjuK0JCM0FBQaAvJy1B3Thx81UkgTm8cd
 VZD+vItHOMx4NMZUJZnumccSjPBXmfY/blCF2H6xxU4O0ozQkxG2uVOl81GVg0uQn4SB
 AVX1AebTh95ePqiNVfPnuabe/NAiMZUvDHJSh0Tb/7+cCn/wgg+rdIS9uWaV5TNkMy9A
 uhKbFFdP50e5s0QBr6e4+wmljglWqvrZNeZP6ps9f/GLByI4vee5FBtGtCOKutUA+tvC
 FiTZEn6u+HIHYXzdD6b+jiAVkpWPsmyEcQi8r6NYE4p6Fi8pEs3APrSPwbmqZI1sHV6g
 0T9Q==
X-Gm-Message-State: AB4q+uE/3embq+pE7eFH/CVjIM+Db23Q42xhM1NJeRHD8+AmN0TokpCU
 oE4ATnqyjw07spSA1BZRR7EIEgP5fmAHLOu2Gpve/fidJWUbBWh81Q0IfjaqaryUhqo=
X-Gm-Gg: AZFdTZet1WW1ubn4k/dty1SNHmdDCPc/Dc58KEUE+ghQBvQ1y5DOXo+FaZTKgFIyqeg
 n+kank77DzDwnCN6JNYV0ewbPwhjzdSUctCLD02eMV7WFUlonLRxS6PJm12fKdeLwoS+aUiYPCU
 vpamVi5RXbi9Fg9VXjdPgCzkKFErbF8QcAmyuh0WFgF5e1Lrzell4zTlNArnFfKmcWi7vWo+YEH
 oWjoo+4jrL3n8KxSkH6aFssPjkjpOLSTQcalshqRtE/hXNgzIrzr4hNZUUIephu9fC3k1XzrAGU
 oJ8eiuJMxjQvPzjLRc1jBtNGbUCt1OXH9LF+9AnXBjhnzpQmPmg5pigFpNUT6du5EHDqivzOoWo
 5FhAHWkW0Uqa3qgMHzGGlR2CXNQ3FDZ8bMGRWbWfy78eQR5cXubAw1QDcIkPNOhsVex/Wg4LgtU
 qHmNS+zzMHAQqqDx72pvYOqKnzqORDDvqA7vAQOdSm9vL0pfkbCeFhaUMpazVzjIQt5FOh0zGM6
 xWULR5iNCGdlodupzeLXvkWedFa4IQsrIwXViGlMCUvGjuShPZQOvAp/5T9T4OELyb9WI4wy6zJ
 5UZx1RmGRKitF7HMG+ZJX7bZJobEdpUEQWI5VCYoP1DleyQk+KnWPrdi
X-Received: by 2002:a05:600c:4e54:b0:4bb:7757:fe6d with SMTP id
 5b1f17b1804b1-4bdb254090cmr112716855e9.11.1797860579054; 
 Mon, 21 Dec 2026 05:42:59 -0800 (PST)
Received: from [192.168.1.1] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d788e9sm127182325e9.5.2026.12.21.05.42.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 05:42:58 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Daniel Stone <daniel@fooishbar.org>, Oarora Etimis <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261114-bridge-order-v1-1-4f11d1c21937@gmail.com>
References: <20261114-bridge-order-v1-1-4f11d1c21937@gmail.com>
Subject: Re: [PATCH] drm/tests: bridge: check the bridge chain callback order
Message-Id: <179786057396.268285.2045764516054850469.b4-ty@b4>
Date: Mon, 21 Dec 2026 14:42:53 +0100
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


On Sat, 14 Nov 2026 20:32:02 +0100, Oarora Etimis wrote:
> drm_atomic_bridge_chain_pre_enable() and
> drm_atomic_bridge_chain_post_disable() document the order in which a
> chain's bridges get their callback called, but nothing tests it. That
> order has been wrong before: commit e18aeeda0b69 had to fix both
> directions at once.
> 
> Add a KUnit test for the example those comments give, and for the chain
> where no bridge sets @pre_enable_prev_first.
> 
> [...]

Applied, thanks!

[1/1] drm/tests: bridge: check the bridge chain callback order
      commit: fb802d5af1fb5f5776e99c23520e195d6e49d212

Best regards,
-- 
Oarora Etimis <oaroraetimis@gmail.com>

