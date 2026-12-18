Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882A4606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UhF2C8Pq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 013EE10E28D;
	Fri, 18 Dec 2026 09:37:52 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C69A110E28D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:37:45 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so17049645e9.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 01:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797586664; x=1798191464; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3sWDrCSRMQ2CIQ/q/Nbvh+na+gzBYj3oDU2p3X6jvM8=;
 b=UhF2C8PqF1HGmv4XVAFoJ9sRlIdKmubQ5WNEjt62V3JhMMzP0+k1KjK+eN5NPmlJWI
 nml/t9397MX2UwOCGtafv5F4fWUGMX7Yj3W0gPlRoZIkPJLYzBp1txHyVZGrWMu5WZq8
 J1Tl/EQqCHfB0KP2U/ZONDLP0oETLkyC110qJfE3hGDdiR+zkJ+pvqsRPMFpBWHh5UFs
 pIsAkvpsR6pRFndzkAwYNalAUUOx3xf1iscpj7p0jxk9vSHrIvwg+oRnsmrDk9faQwCV
 DmWcQYDf+O6Zg87OGZNOOCdF5mwgxjFIYVjTw8x3ArPrtuKMFBfsfNbvZ2rYm3pXSWco
 2qbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797586664; x=1798191464;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3sWDrCSRMQ2CIQ/q/Nbvh+na+gzBYj3oDU2p3X6jvM8=;
 b=0J5B6+gwn+RqOdsuA4HBiguHYU4DEYc0Q3qZowv3+BiL983ppnsJT9zvvTg+A77yfm
 3GLN8TNEbNVRz+qAia7e7eS394GNYkVY1kbkohcTbjJrJ5zHE8CrL6V47JrIsFclHKVd
 S+qHxQ3cOcSKJ7nATj81GmRz6vWgPnfR3XLgcBQF9N+e6YGCgJB87A3R+Dt6yqCX7zb7
 F7xRikaNaS6gd+4D5/ZyyLxKQb6USvACLIo/2M3KR1RqrrrweDy8LGcV1spMSDOFa5/z
 lDIrZWJqnD92eotmGXyAimhD3vfIvhzJfzRnMV72lwZEhk4A7CIJYN3u+9tpy5hhf4ve
 TXUw==
X-Forwarded-Encrypted: i=1;
 AL+hErEjW4Vo9e90LNUCcAJRYId2jDIdltLBnGBw+pDB7ukxZkDtOMK8DSC4WzTvU+IWRFpYGYecDOpWxKA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEkMdRAImJfn5kj836afCVrP/YtAEzDlTKbCY7t6NZh3qyEgf/F
 SlznWbYNfC0gZnRdr0ps9+5oHzW10lLXSp2U4m6LoqAw/t33nP//HyyS
X-Gm-Gg: AZFdTZePVTNZBaQq6sr2kdhUnn++7ngSkreuj0PWV8D7Ay1K2rBD4c/Jsv+spkjKtv4
 WNLDtEKcM4Izkd+nYPPznoafrdHQee/Kneok/FvUcCDlmslnxOvOsSJDJ+O4YamE6Aqoqekm2zm
 UgeuJ4LwTEWz2JhUCvg399RFI9ZMc9U1kprZ0s6kEGhNkIzyP7KTiRAdC4f2SeUR8+l8a/RmCX7
 oBwwIYt66DMR/GxqY3RYcq1X/5e1uObEya9BsTcilNv9062T/VgSbmhEIaYLy8OZOPkmLfJvjki
 0Wbzqd6WG6SNBKiNzPqOG8qjUvhBNmsnjHONNwx6nJo6JgAQ2TLA9YO21afs8oxJL9FK8sHmN87
 Ca2UMqf6oKnwDbyiBWbKxtqjV78GEDk3+91f932K5txJhV2TxOmd5WDUHmGQYn+yNJop2MNCZlt
 d+9F/YdanN1Bq1YcppSXmcYnP9xrPAmdbo1ft/FJyEmhA2PhBKg/6Lput3QlWBG7avI5j/xBZr7
 mz70rz5qdx3vFPt2EQkgW7aqt0kF2Xsp5h2hMVouX3YJxKNsBLiBrSk+t8gqV/qywoUgFOUNLkC
 02wQX+WqBERWbGWzEuUb9AuUJLeOfDUOnP5cCz01MnmZt26Bgct4
X-Received: by 2002:a05:600c:6748:b0:4bc:2d18:a4a with SMTP id
 5b1f17b1804b1-4bd9e0b4b5emr75128035e9.18.1797586663952; 
 Fri, 18 Dec 2026 01:37:43 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897ce769sm379501345e9.15.2026.12.18.01.37.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:37:43 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Joel Winarske <joel.winarske@gmail.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>, dri-devel@lists.freedesktop.org
Subject: Re: drm/vkms: CPU lockup when one commit spans two CRTCs
Date: Fri, 18 Dec 2026 10:37:38 +0100
Message-ID: <20261218093738.61219-1-oaroraetimis@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABKMkP+JCX7V_WPM4u4bVFU4ZKxeQY3Ax7nnLrMk9E5V8jMf5Q@mail.gmail.com>
References: <CABKMkP+JCX7V_WPM4u4bVFU4ZKxeQY3Ax7nnLrMk9E5V8jMf5Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for your report.
