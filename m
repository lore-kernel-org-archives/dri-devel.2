Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549B9606A321
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 00:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j1rIOmoE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF6C710E055;
	Mon,  7 Dec 2026 00:34:31 +0000 (UTC)
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com
 [209.85.167.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F92710E45F
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 00:34:25 +0000 (UTC)
Received: by mail-oi1-f197.google.com with SMTP id
 5614622812f47-57ce46ad0c1so3817088b6e.2
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 16:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796603664; x=1797208464;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3XwoNGitwKtWwHGtaOpHPBWJf5f2bZzkhV7cW0zjnIU=;
 b=j1rIOmoEpIxGKiCdj3ituajYj1E7GoIKgwxufD+mtjzHGdursntFy4mwxBrAexHGC3
 x9FDg+tJCtvP7T3vyv2quEBet4TI+CZZ1dL5UK6Vg4M/M7ebErcLS4lx1/gtjZRpmG3+
 ReF7h8CSuewO9VipcuqmqOSw/phE0aQXY4wkeoiqi+ZrJ976liNVhrvshNWjXE3e8tF1
 KO0JzyfmnZXUnR3HRY5mCYcIBQfXUsWMi+WMfudAZ3TnlWgPrfmgoCPq+je0+Ifuu+zp
 VblI1v8j5tuLbtg+dPccIWBiH7B0pgcQFpvPPg0G1jhlbrYWCM344w3FMicV0VwqszMw
 0Gww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796603664; x=1797208464;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3XwoNGitwKtWwHGtaOpHPBWJf5f2bZzkhV7cW0zjnIU=;
 b=ONutvER90K4mr7DC9hkxptT6epC6EIU/UOdN9JJrueblLtyLUOGsdYHxpdH+AmJVr3
 pyDOtpoZOlzbEOqq/T5bmy/7LgF3c6GCIMV3pUmt2NncUtwnC7Zz1FyBDJC0/DitzWAj
 FgCgLx+bdaCdBdv2yozvM1lFLq3bYDTlmW0NjpRkKHx1GI7W8pBpCr55ze4g2Mpurq/t
 3zcTW7EeR32H453GUAPTSkadNnEBOBdb63osOfUeeINnKuCC4zA25hWHoXMignqWYMQk
 tMCqVRl5aLXbhchF3yPNrFhePiUxq/9cAsfBnMX6U1ufYLpAQgPr0WeYMWvoOlGLWi2G
 f83Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEJLEbXL1jrTof1r+nj28jNBkNl4+OV8fgudKyctdURUSQKKo5FTTfw/ylqf7yKUCOiPV2dHWB6zCM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8UbDIRe8UAgL5dvLmWHYeBh/mle0Zuqzvy/sqJJUBZGIU78cHq
 7PRtvDNs5esMJvNwHNEYFCUZ1e79Z7qHnssCjF0qVTY1xt3P6fv2aJM6tlnBVCfwmHTz5roSbuC
 OZ9ydr4FreA==
X-Received: from oikx18.prod.google.com ([2002:a05:6808:c052:b0:535:ea48:225c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1925:b0:573:8745:a983
 with SMTP id 5614622812f47-57f20602784mr9650480b6e.27.1796603664148; Sun, 06
 Dec 2026 16:34:24 -0800 (PST)
Date: Sun,  6 Dec 2026 16:34:18 -0800
In-Reply-To: <2026120735-outskirts-caloric-4743@gregkh>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261206172242.3911853-1-irogers@google.com>
 <20261206172242.3911853-2-irogers@google.com>
 <2026120735-outskirts-caloric-4743@gregkh>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207003418.550350-1-irogers@google.com>
Subject: Re: [PATCH 1/2] drm/amdgpu: Wait for xcp sysfs kobject release on fini
From: Ian Rogers <irogers@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 "=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Danilo Krummrich <dakr@kernel.org>,
 amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Greg,

Agreed on both the changelog style and avoiding untested completion-based
kobject teardown. I'm withdrawing this 2-patch series and will revisit a
cleaner approach after v7.5-rc1.

Thanks,
Ian
