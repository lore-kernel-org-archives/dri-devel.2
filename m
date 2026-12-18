Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3531606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WaPetH3n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11CEC10E9E4;
	Fri, 18 Dec 2026 08:13:02 +0000 (UTC)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com
 [74.125.82.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8D7910EB05
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:12:55 +0000 (UTC)
Received: by mail-dy1-f170.google.com with SMTP id
 5a478bee46e88-3874781f6easo179979eec.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 00:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797581575; x=1798186375; darn=lists.freedesktop.org;
 h=content-type:references:in-reply-to:subject:cc:to:from:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=OtkTWkNzWHbO/S04+TT9MUxjDyj35YAwZiAt3szoxlo=;
 b=WaPetH3ngN5PpTwWLrbY31qP4zFqsppAr9CqLKdNboUPqilGTtbssHGeAVfHhiaVaV
 o6DHFZAyBunRRWrkwKRgnekzouLR8QE130/Wj9yYc/Xe7pK8cmjeEU2BGJGVNYbdas6I
 aeWgKnM0YWqq7oDONP+BdBNToM+JOXyQj2MsEqYlE6DjjVjRgXzYX5M0cLD9fjXEhA55
 CWpTO7waHiX5oFTv3PUIqr2cZoWAAiloejm/xJmXl/SbjESB4SK/QXoJtoKlSZlQflmX
 PkeXY+wDYpqyZqbviSAsCSqU7q4MyeWZD9KWWohy/q9J7gZ3hNr8VzJOiKP+4WDP5OrJ
 oxkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797581575; x=1798186375;
 h=content-type:references:in-reply-to:subject:cc:to:from:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OtkTWkNzWHbO/S04+TT9MUxjDyj35YAwZiAt3szoxlo=;
 b=fsBmvjxO2k+AS9jJy1j94DisELDqtKn6DkepAuxxUNmdfatdFahfr110gcPpeNjpJL
 JXyohfOIjNUzxeol5NiKs4HXAh7Wr1l1tSJgy5t0UeKcBSuF5oUuomKmwb9FiseqyS3i
 iOz+z9o56Gfhfu3YkNKDbCExeMU/k/b4UAI1hVDENfdwkUU1qDW0faVH38JUhtyTNYQ+
 PfTZBC3W2AUUXbNhqB+bseymU6lPDXU1iUoK34OwAVi7d1YMFGUT323uXYVfqFpLtrtf
 UbNXLQCdwXxcY3+NNnkFXJe3QhngykTdHhRYk/JXXAK3Lw/41MfW2D5srj3YeV1bGtnL
 Z2Tw==
X-Forwarded-Encrypted: i=1;
 AL+hErFr7V/q0e+cyCjfWimBgCX48unp88WDbcEw+1iI/lms5e7R3UIvSvLjL0zO42lu+5Sc+k0NLW+wafM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEThu0Wi/u3rzgq9qPDUOswCRog6jEXgoRUs9vwLulXttYt2SfO
 a4+G7aM0YFJ/WLo9TlhdtmJyJw+UciRcfVTW1DdwBJNiA6fywqjBNSRS
X-Gm-Gg: AZFdTZf2AjE6fwO3TsobURbQEBYfnHIAJhkkxI7pP1w3C0p7VkRbuQ/cGWMD7sCSJDz
 37172BeNwphmzb/XKDPKCXwxfu4TkrMw8BGEMLTItRlAGidessrRCuy7kkGEI4ug4EdK6/DeeLV
 OZixzM042UY+NlyWKgeFrfalB7kpGizDz6OD56pIrEttEcPT1H0uyG0Q1T/RlNOYrztIalZ+qjV
 8/kpp40Auu6bUYp1NGFjgmw9ZtMztbc8jvMX64Ye4nMef2yJwZnwrRzw+UCC2oYZL5Ar6wVaOpy
 gwbHPy+OHdTupX5dKT0xVHZDA8Kn2td668Ry5f3nZDakpfsXaD6s2oBE8HBZmLxvW8y+hjHYtui
 3m4020nDmQPuNuLBb+HRK30/KCqye4JcKC0Rbn4K8PFajEw8XOjfG0/ui+H1QCT97Z0//wyo5cE
 JK5ATFByX5lW9KGZgwABQVnn5rcgt+0MkCv6Lmykt/9qpxp6ShnPViV+LLlrc2nrf6d9LF59HZr
 dFTyBclt6bXahFpfgzkTJBixvF47RKhErLeqVdO3Cp9tU0q/3PQtPaeWQBBYxqNvZVM5igt
X-Received: by 2002:a05:693c:a8c6:20b0:38a:7b8c:f0ca with SMTP id
 5a478bee46e88-38a7b8cf17cmr3858774eec.1.1797581574730; 
 Fri, 18 Dec 2026 00:12:54 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419f9dcesm25967110eec.12.2026.12.18.00.12.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 00:12:54 -0800 (PST)
Message-ID: <6b24eb06.c4efa647.11aef8.5cea@mx.google.com>
Date: Fri, 18 Dec 2026 00:12:54 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Philipp Stanner <phasta@kernel.org>, Matthew Brost <matthew.brost@intel.com>,
 Danilo Krummrich <dakr@kernel.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v4] drm/sched: Preserve entity->rq when no schedulers are
 ready
In-Reply-To: <dec331d0-b893-4be8-acdb-a80abf72ba0c@igalia.com>
References: <20261207112959.1981265-1-wirsbf@gmail.com>
 <dec331d0-b893-4be8-acdb-a80abf72ba0c@igalia.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

On 07/12/2026 12:49, Tvrtko Ursulin wrote:
> I think this is fine.
>
> Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

Hi all,

Thanks for the review, Tvrtko! Gentle ping on this v4 patch -- is it
ready to be applied, or is anything else needed?

Regards,
Li Sheng
