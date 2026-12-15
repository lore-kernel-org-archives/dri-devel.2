Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38ED0606A691
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAMQnRpC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 983DE10E5DC;
	Tue, 15 Dec 2026 06:59:39 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8A3B10E5DC
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:59:33 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bd829e7984so3626075e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797317972; x=1797922772; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=aVaXBLTcfNBarEMHB7+k6VTqmJ/nQqbxEHBnfztfKvA=;
 b=FAMQnRpCjW09r1gTCqSBqnCWURHimJpurt88bbK63j3NTj9P3rrORv+/3zSOB6QOyj
 J+B6HVISYqru8GyvvDxTbiwhQ/qqMiOstXArR1Ug5/DoUHc99OaX/9joaGn8fIqPDhg6
 jvcWZaOPyYCBQGIpg6to/qM0G09QG9PB71xSUDIsCgLxW1xaDGhqdQ4o3W1EKy74pcLC
 kj5wrJelujLel5FwQzrYI3Hir/8sWD5ZoMWGnv/XyBZk8ADCSpndlqfWc+ytKC1LjbyE
 F6e8e6+Up3+RdWVyxNxd5TThQgLTMvgaBk2ePd0cq6VjX0Yqt4WTJ2l8K3icr9yu5i0p
 UMYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797317972; x=1797922772;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aVaXBLTcfNBarEMHB7+k6VTqmJ/nQqbxEHBnfztfKvA=;
 b=sNh7G2kaMPSWeaWKf2H5944F+OUUwOfmqTPoH4/eTHipeYJwgmXUg3j0V/PuAHoV2h
 OsJRgLCGQpRo7swDXNrQutHLitMEEifLbTdPce6gjhpyKLS8s1/o9RZNkBExALGIQPF9
 sOfS69TzbOaIioDo+F09Yp/eTV0DLEcgVOy7vFKr/Qjd/Uhpmix13LlLlZsJdH01ZEX2
 WO8jGtbgpJ/cx6os9q4Tlfc2MlsbR0jOAcxRnvx7kqv4vLbJbjsZEMhmM14URmTRSfv/
 Xm17yvh6f1GKdz1CEK7zqV1sd99lgmuzXqoIR6TXnqx1MsNq3Rr3c4gU151rYKxLj6zD
 f5sQ==
X-Gm-Message-State: APuU4Z+78ejtBB5K3pjHXZYIao/5ztygBOhBN5i1D+RsIinCR5pH9K9u
 M3bRwsQ0f3FD0ZjxKy/u68M1CuFyBRF/L8agEFTqWduNtzmdla5BJqLM
X-Gm-Gg: AZFdTZfeK4Cz2q49ZTKqskCU7aqtcrWskS61ltn3emQz8ozuy93LwHcvu2B8jiFr5Mu
 1KJ6PqC0tAl0ttwctaoLLd6L7Q+GU4Ti48XbOB8uF5XJVHJ3tsq14gcYyaNDbpLUBq6TXf0TQkM
 d5lQOg8cMRyFJn+I2qOfRDsnWwmHf1v2IdtMEV8wAjhqRdjM/msGXcznv00+xRYlevmWu6SxOqR
 MYCPBNLZZazO1P1J8wPNsVbUIXAE6w9t0vigWrQloDx8POOS8yAbgr8v4Y11Fp8G6Ishh66TGZe
 1RQ2lbbLLtKG/2kqPY8s7OXsaqwK7kjVRXcosWhTgZrznfjP7ghcsmPDxFWGLOIi8wQD6e/o7EP
 Gs9bQSISOqJJbBBQ3KvO9cSVgT4MhxIqd2azs9/NuICxciKqS7/A+HhZUuUay0cj2faxNgjxLIf
 X9XkM5Us87kaV833uMSJ+kIA+i9OTFMCrr4GoKtyNzhD8adi0dZSpiwKruPioRKxkuPFcY3Lwl+
 LdNdkwO4J8QXOhfRV7uy5REqD91ZShDTlDrcqP12aQp4swG7/OrYPW/WFS7SLG2xBOgUuVA6pDy
 WNyYMJb/r7Fh6LdsAn2kooVWz57PqC+Q0nhazgtoJYVfR32UOFPI
X-Received: by 2002:a05:600c:64c8:b0:4bc:7c4:2348 with SMTP id
 5b1f17b1804b1-4bd8c1a433dmr15561855e9.15.1797317972108; 
 Mon, 14 Dec 2026 22:59:32 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8977c8d4sm71164905e9.4.2026.12.14.22.59.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 22:59:31 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Linlin Yang <yanglinlin@kylinos.cn>
Cc: dri-devel@lists.freedesktop.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Subject: Re: [PATCH] drm: fix NULL dereference in
 validate_blend_mode_for_alpha_formats()
Date: Tue, 15 Dec 2026 07:59:25 +0100
Message-ID: <20261215065925.42161-1-oaroraetimis@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215014154.106346-1-yanglinlin@kylinos.cn>
References: <20261215014154.106346-1-yanglinlin@kylinos.cn>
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

Hello Linlin,

-		if (fmt->has_alpha) {
+		if (fmt && fmt->has_alpha) {

The NULL dereference is real, but a NULL check only makes the crash
disappear and leaves the invalid state in place. That is not the
problem.

The real problem is that the warning is emitted without checking that
the format exists. When drm_format_info() returns NULL, core does not
know the format, and the blend mode warning does not apply.

The fix is to check the format before reporting it. Core validates
formats at framebuffer creation, but never validates plane->format_types;
drm_mode_config_validate() is where that check belongs, using
__drm_format_info().

By the way: if your driver has a format that core is missing, it belongs
in drm_fourcc.c's table. I checked the tree: no in-tree driver triggers
this problem.

Thanks,
Oarora Etimis
