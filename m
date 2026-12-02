Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3050A606A32C
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+OJeWpW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95B4210E299;
	Wed,  2 Dec 2026 21:28:54 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDA3410E299
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 21:28:47 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4a207b02a2cso97844445e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 13:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796246926; x=1796851726; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4u/J+qpPnKdHrBz8vz8ftbE83ej1C7At6HBzaqmSroY=;
 b=P+OJeWpWWaBlDGWSWUveWeOX8j4Eez7kJ92Vk/Bv4oUMwxIEcSLl/pU3Grf+iZHvD+
 QQNDww4c3P5TvXPWmWydh3S+rmCQDcdJq5xJKybRoQV+jlu6jeDlDk7dDjacS4r53U+Y
 L6zq1aDRIBk9+UCpcRNNmAjgcXp2XXR9TIaKRLGFMcMsMjv8+DajQxjYmgjL48qNSkUw
 xir6TzRA6MuYNmu7NsT+Xcvf0DpIqOugzRczpq+cMbSMXwo66RcdTFQqPXhZkU5W7A07
 BVx5Nb8LQ6HH4hiAZNgpEj2p20GOmqc6AOjHaypqn3SKM2onMhc8BX2dmyG+Uv3fxS+O
 296g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796246926; x=1796851726;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4u/J+qpPnKdHrBz8vz8ftbE83ej1C7At6HBzaqmSroY=;
 b=UEACriQ5TDjXWSnsEBYhdWnh6KolehzYhyXSr0A4VwS9d09PRyyVRc9lr07qjwdNOn
 pNFQ9AM1/KgFBYloD8LMiGIt/3iBcYWPQ3HDUR4rfBlQunSjEPm+dKnQU7GZXK5r0AjM
 QbwBCNhJ5eNp7KAeo5RbeQQjf94EVMhFWsp9+o5H04pdDYY8ZXaeMaVBaDgNdE3Jjh7R
 thVbBDOXWIAmalXW+MPokrTPMB/NoWHHdZbmVRDEF+ZO2JTf4e6UBf2A7YqaNJsc5zyN
 pfUQX5FS+e7Yv5EwcmKYEemg3UmAda3WT3OzwnAgVz6PK6a6ARZ8Y0BtLbtnWH1M9Ty8
 laOw==
X-Forwarded-Encrypted: i=1;
 AL+hErE+oi2SrTUGCo0TdbQubBef1FqWGN9dO7mysa29sQQora1mKsqyG6qdJ8ogwrQzMvCBJbq/5xeEVS4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9fSaKZMYz7OAHi/EaWWXlBeI6maEXCHZU5EXycQi6CVDEdtXvJ
 Wl5YqY9sLCnWZdr48D1w0bm2P5fOQ2x4WOteyXxPARmR5a8trNUwcNJ4D0La3l2U
X-Gm-Gg: AZFdTZdNPfJCKOXfyR4uwpQEYH9Ppw49MCTYkXCprJh+HD7OxYEfY2JnCnqeh2hByCy
 cSWZXBlXaxGA0X6Dc3g7Q6RT/GcZShB4tZ0W/CRhcMbTBJGgXtbJ9raVBdobYMxo1nMFWHez1Dg
 UMbvk7shR1FFBRe/etZ0b4ZYQgz+gfR9I+DkqtD3bGLw9ebK2lyhJB6mUi9y7n1XH5/naBA4yIR
 CaYPHvqqjK8uPTKBjv9BzNDjHphvjy1MEdPYa96E7ti1+HAHFPt60COmzUbfw9UJpse7kPkTRAF
 Yb974O/Jrcr/IkC1AvRi8OEMPA849UyyTu2AjNas6/BqDwEP4CDaFesYOFqm+8Ud6J6B4vxdY49
 4V7gWCqTX1zJTR2EKNvdvxsk7qpoiuopdB8rsWgXzZxfAtByyEHCT1g+ntc4851rnxbyu6WtNHN
 bXxl+p8nO1d+i0wA9/YYo7tI6uWFhMWIYjYhaG/dalXBNN2dOQf6z5nB+5Ho4AyViVjijRI+HUC
 TI1NZcaNBnPjs6Wr8R01cgGttReg5d2hAcGw6oeD9SQrVmiGAqAiOJwh44F0G6E3VZNoymzBQSA
 3Ts+0QvVghMvA/Kbt5DgLpW4SIq8HwDD1oAqNKxu9na9E1ghondaWoA1Dv1xeBPR0M+j9+bMzi3
 iJ/79ZDUlsJpUYU/mDX0Q4qum8xO2OQVHrwQBuHYTgLHsPgz55FDTA01GEayEOfJ5lP7YuOp5dg
 XJYfa/z0k4HIxF
X-Received: by 2002:a05:600c:1d03:b0:4bb:6118:4f57 with SMTP id
 5b1f17b1804b1-4bb888130cfmr933938955e9.18.1796246926108; 
 Wed, 02 Dec 2026 13:28:46 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net
 (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00daf7fsm16659225e9.13.2026.12.02.13.28.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 13:28:45 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, Maxime Ripard <mripard@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/sun4i: dsi: set the connector orientation from the
 panel node
Date: Wed,  2 Dec 2026 22:28:42 +0100
Message-ID: <20261202212844.3032693-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261101203406.1360656-1-romain.tisserand@gmail.com>
References: <20261101203406.1360656-1-romain.tisserand@gmail.com>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Gentle ping on this one, sent a month ago. It still applies as is on
today's drm-misc-next.

Thanks,
Romain
