Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FAD606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HFiMqKvZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0686310E39F;
	Thu, 17 Dec 2026 05:56:59 +0000 (UTC)
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com
 [209.85.216.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A9C71122C8
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 05:56:44 +0000 (UTC)
Received: by mail-pj1-f44.google.com with SMTP id
 98e67ed59e1d1-3b5f0fe6f68so90144a91.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 21:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797487004; x=1798091804; darn=lists.freedesktop.org;
 h=references:in-reply-to:message-id:date:subject:cc:to:from
 :mime-version:content-transfer-encoding:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=d73uJOngctEh+4LVTCuBnDS4UsmuYD7xKzSgIE76i04=;
 b=HFiMqKvZc74xWGD+aUua70bYUayYZcBbsm/Hf2I2dSEXh6GNDAxvc1qMGcRxrapSrX
 rRuvF80AyhPUstqnmlTESemwkPc5oTHH0LyxM1dgST285WHMMvb0qfR2rZ4Z0l1MkTuU
 e29YXo/bsUYVi2wGlNWjHutmLtJlFDgeshsDjKa3cBtkBLwxdr5H4b0kl4cM/+Pzi1pq
 QJZfCcMCONHgTQBiu2FcMIZmItA+QRBzgI362Ut6rE4ay8d/CGLjlkjIrnrcI7ItdKb4
 Bh90i9xkd9rY6Z27Sb/ROWuIOBDVH6Y9dRsWR+MaXLMnSNEhB+wqZbhIvhmSFZ1rNEOF
 hr4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797487004; x=1798091804;
 h=references:in-reply-to:message-id:date:subject:cc:to:from
 :mime-version:content-transfer-encoding:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=d73uJOngctEh+4LVTCuBnDS4UsmuYD7xKzSgIE76i04=;
 b=Byr6/3Usfo6Fh6b0cM3iqtLNnPvabLytQYwCxVEWtIZpyw+An1LJsFugUB+bRhRgUP
 WxuKg906cKEqv8JqrbwlEJdnm9zOnu/8cOYakUX4nv3NBGwwNUuUrNCm1wr+4vJ9/puu
 8FqNwf3665LrOKGKCTt5HpritFmn3UDCjwum5z/18jTGnI9EGCsvqfiru8l/NLKSixOJ
 2mlTwtRNbyxX4nW3J7b6aCg1buIf4hsnlwNAZoi4/8Y+VGKuR0w8wp+BQqn7TLrCs3Jn
 QctU8Qck00QGRk39SGaZXmbtbX0mCdnbv+jEioKipFwdbBr3CcHlpAVPTAspR8ArEUjM
 rVvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFQAlwVFR3xudOPH3qbvtizpdw+ZILaG++H3X+KDr8eNtkVWV57AvlpjZ5DZXmCv3tySTOpzEquMl4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGGQkiYPyWJvxoHPo5eM4ZiscTKdEaKwX8FsNlGpXRR8RydtqsY
 5UaueDXzqem8mifba846SXF6zRojK/fjnPtkXlEZpSkLuRVh++hlzhZ3
X-Gm-Gg: AZFdTZfOOBwQweMDsksKY2eNOMHnVpnhDuG0AjsZOIpO2TAnTYYN84fJ+Cb8NaNcts5
 8dP8eS+4x2nmwZ1WZo6nl3SYWVSXek576nxueNOP6AZbib1S20etoSIcr4gWTTq0FMzU4CoTVE6
 kbaVCJFedcludscSrHoOP023rVvrVEt8ILNPQyiZt4gzEcTNwfwxK4ZgMkpdY1dnwkZ+lu/FdH2
 QenlDMEiCwepFQjuPj0HhR65+Aqlzk8LVGqLUXh+63y8ItqeXBBNbDIYRd/bOgJfUx0buGFnBcS
 RtbXekbYInDWkaSBa2hftFYwTdLrkGCp7wfFq6/FE5NXot48ClCFVf6VhXk/Qz50/wpOXd1W8dc
 0JCdR4oZm4A7ANrGMqQaOeynRKYlpbDsZhD87M8526B50JwDOaB2tZWCJOz8dko/YmabsFA2/lK
 vHIXDLQt7q/QyUhdG2foeL6K4MrgqJUSvqxzHw8gQB1dq0154L0mLRW2mIkejbwg8ytElA0Rjq+
 0jmR+x0Tf/24EFcw1aIN9HgcVHOdCeKhKDEhB4RfLvrV8GJ4qLMwKrp2edx3Fv/icPKdLpOAG9f
 oBiUbGiKIvqGoYbIB5S3nIMDuK4StpwdKf/fIlvSnDF8l8lGoQ==
X-Received: by 2002:a17:903:38c3:b0:2f4:990a:ee19 with SMTP id
 d9443c01a7336-2f54871f3a5mr14343325ad.0.1797487003661; 
 Wed, 16 Dec 2026 21:56:43 -0800 (PST)
Received: from [169.254.0.1] ([159.226.94.124])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a56c2fsm69896715ad.31.2026.12.16.21.56.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 21:56:43 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/lima: serialize heap buffer expansion with bo->lock
Date: Thu, 17 Dec 2026 13:56:41 +0800
Message-ID: <179748700107.117346.8557648641275144343@gmail.com>
In-Reply-To: <20261208095822.2975972-1-wirsbf@gmail.com>
References: <20261208095822.2975972-1-wirsbf@gmail.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Qiang,

Gentle ping on this patch. Please let me know if you have any feedback
or if anything needs to be adjusted.

Thanks,
Li Sheng
