Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2D3606A337
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4NU7gLV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F43F10F558;
	Tue, 22 Dec 2026 08:35:23 +0000 (UTC)
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com
 [209.85.222.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 143CA10E9C0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 16:27:27 +0000 (UTC)
Received: by mail-qk1-f173.google.com with SMTP id
 af79cd13be357-94c649bfee7so315667185a.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797870447; x=1798475247; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
 b=H4NU7gLVXeduwREy7PZ5OUtwtz5BuPukl/Pj9mpN8EGTtr4jUmNgwCujqom/jS2Mhi
 l4GovntaA5lBaz5/6SPHh0ws+DqT5lRKD7hYlgPPK1+c94bNR2ElpV4aS1VLRxrguV6U
 PnXbhn0Dz8fi87Ixxk2arA0Z5AuonKKiWIwq7gF9kyGbYz8T3YAs/vUEKp58cOwYRDQR
 ngyuI6grVI2sVFJHMM6JRdyPW9upuvaEhIMxIIdalVVBPKRnB9JojW6xELw/scV6VpUQ
 YXB2vwenxrF81LjGg6NE+GK33iP0zdeNhI0PPErF6hvpUUPhW5oV+rBcmaRpTmM4hoML
 z+dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797870447; x=1798475247;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
 b=gqOqvk1lSL+eGT7ghQumb3FBjZy4i1JSJumDBBTZgzyU27sZn3zTejQJqMO4lhsIId
 xidfHhdjJE4bMoVMN3hhk5TlR+z/QLLSOV78oY8rAokeOwUpzFUnVqGSUCmFVgb9v0wM
 g/Yhdh93fryCyglqEGxRQJO3lbDdYu6x32E8QTuc7EjdieBCTu+WDw3xgZOT4p1jceyv
 o4zQ1yLaJxMfLCd/CIcmoOlmTXxZKX846rr6Xw5pKM7yL8xPq78Rb9ICvxJnB+A69AOJ
 1GhzR36lSWRygQ80yUL5qOqYBknNwePgy1P0M2oONft2N0Rmonsfg/FoRaDF5S+W9W6N
 /l9g==
X-Gm-Message-State: AB4q+uHeAfY65FWQbMfnfn3A4ce3RoOae1mLNJ70Mg7gcA9BlF8RazIf
 ZuiJ9JZ6/aSgBmZL9/EkIykZpuh5r4jccUc7eVGTZ2XXie8boCZHI62y
X-Gm-Gg: AZFdTZe2xFRkeRepqM57MYYTqmq9EHVG0LjcsO/gKur02O72ZXRUkBEVZlxA0FHT7xB
 wImJi95li5uzxpA8+CCsvLKZy51u8zDIHQmIWeVMXYuUHpw+Df2MREVz38K5tMPYwux+M0mi7Ai
 5f3t2QDbFGijo94SyU4x9azA7gpg/lmDeQhc2N7hzP8FTY7ybEbMF3W7yjl7ABfqozGCHcUkKtL
 94CwB6NLxkI2w4AZg9+FwfCkbDO1DpRxFyk5bzE8D54jUbBNj+R/VUfQ5mQEKgBRn5GO4qVx2oA
 BQn1/AETSS2TCLMm7btFGXvuYXfYs771Wm/7oRxFCV+Kx12b/A35Yi0AYyEO6NSJ71X6eGE4uNK
 HnSBfjCx/GI+/BZ+LV6kujYFk59PmVCMR5AT0d3fOVVKNT6pK8kStIIokZKVh1yKj88akULfoMv
 9H3FoG21C6j0W7fufWA+5uz53GnXLXv1Z9K6lvrzcTmUnNJf8nDOgF8KFTBhT0NXvuDrjp/d1lu
 Nnw+mfXH+eqcIo36mAnopd8gB4a90CKDv3TttaPr1i3n63ztZfaoa7P6eeHs1Y4HaJwWz9NyO8d
 RCQNnid3eo7WkgUEFMclUdlvDYQkOIEBctYzIKOH1w0RyVAB+vHYzNmWnyAo9MwDW9hr0pzmh9P
 klVfu86M90Sp0LHZzyDWwhAEcFCzNuwI=
X-Received: by 2002:a05:620a:c45:b0:955:2c49:d487 with SMTP id
 af79cd13be357-9552c49dbd9mr292638685a.66.1797870446852; 
 Mon, 21 Dec 2026 08:27:26 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu.
 [128.210.106.74]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951df42b27csm585427685a.20.2026.12.21.08.27.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 08:27:26 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH 0/2] drm/bridge: dw-hdmi: Fix two races on shared state
Date: Mon, 21 Dec 2026 16:27:20 +0000
Message-ID: <20261221162721.14808-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221011924.20107-1-gyf161023@gmail.com>
References: <20261221011924.20107-1-gyf161023@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:16 +0000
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

Please do not apply this series. I submitted it without sufficient testing.

Sorry for the noise.
