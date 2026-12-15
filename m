Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785B6606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zmp4VYy9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D079B11256D;
	Wed, 16 Dec 2026 08:36:15 +0000 (UTC)
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com
 [209.85.217.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C76361120A3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 16:04:17 +0000 (UTC)
Received: by mail-vs1-f51.google.com with SMTP id
 ada2fe7eead31-7db23484485so248033137.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797350657; x=1797955457; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pa6GuK5Zyd83kjTEgCsOmNvISFlreBAn02r62xYsZUI=;
 b=Zmp4VYy9+yH/kXJSIqNPt5XjgGGery/Vjz4RdFJbGCELtH5f3+CbCkd8JFX6tlC1+j
 7GjaFYkxB+cA+qhIkCPkz870vhnWHzGCcSPeZaRs9LYAKwQ5vTH0dCXncmywAQryvkpT
 r47V0iv1G5Px09/Ww506FwIFHrMmJeFUdbvKnqg5JlMgW1sx/cNc0kNiD5iNW51LSUpY
 F9CmhQk5SSmLndLO/REEXUDhsCpByH25fDpbQlQw+B+e7bYvlL5h/mBdmHBOz+IZV7FE
 5/M9yABGF4akYSq9R2J8KZgisBb9yWuL5U1dZ596hRURCka1GUpD5Ik/K8JWraI4e1dN
 BX1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797350657; x=1797955457;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pa6GuK5Zyd83kjTEgCsOmNvISFlreBAn02r62xYsZUI=;
 b=sBz8qG5po/1nglcNis8p0nRcCOE+J09VEHRQQu2FvgZWwi533FWSbA5Pa4BEPoCQWL
 iIf4BXuBAjPbca2sFXtIQjKKYy4PkK537EZZzIHBcq1F4G/XNHUFAsqoDZW6sDqPZTC0
 SK1nSoMZq5SmtVxnSOY7S+MZnpJhMS1ahDrdWpsx93PA02f95I+QbtkE1R2cYSlN2W+M
 Nyf4hDQNlfM++jsZkv1zZI8OztAsk1cOENeXvsPKG4Gi9to701HL4NeDVVtwzbY/E8Rw
 ciqBYlLFo2UehINLtfU5oXvx+EiyNv6q3wfUFOZqX5YUx/6QUvc6r0qz44fMlurQnFPm
 vCGw==
X-Gm-Message-State: AB4q+uEdjPCOozHfocq5yE97OMgIqC2Oky13IJkxeO2vnSPNsnbnrXDv
 pN7xFwrsZp6ZiwJWJfFVUO2sNR3vCp4l434x+9nQgt9L3WNItrPhXHqU
X-Gm-Gg: AZFdTZcGt5sJtc62slUZRepJ/zZpIbK5PpB+5emqN6iH3eRz1RuAGe5dUSwk/fdV459
 6ihJMvIhJ6wasX8oDARiJxSQquSHmD+clH4kgo4vtqXPcaZi/UWWthWnJVv3WeHoBl4mBep7tTv
 TSSaz4fUGHm/LkCtoDK1Sw9fBY+QgrnGFlUty1RyedajB9ox6HWBZilya1IVte4o0sIxa9FU2Mg
 uMXXE+4h7rBNwg7uyCpBnhNIqhZY2fgzME+yqfbsUGmgLFRPHuQXybgaOHs5vb3QC/UUAAfRiIR
 yr9XtgyAW/B7caww2uiupseSUrYETEtWrUtEOsJSmbtNNY/5GzsM+3jKPPodgClazsGo4hdmu/F
 bVyP5VizZSsGUzB96/CCR9qnmwXmED/vGddt8V8WmK36Rf5ZcD5S1MQ9e+gSZ0JzVjraE5F/QBZ
 WHJUKOIeKdnnRobEWH1F6MZLE1mRGfiUyVn7RcvK9G5ZREkUkgdzjjFFO5GFSUgkpqJ+COLrw5q
 Ki6gf/p3RelgJxgWa4O0K0zBZjs5MJZV5QDw/ABDeau1FSvRZjTsg20xwHHcBG64YLLyeYJW9Yi
 7Jl1ErXC1CqW0SjRdfGIcM0O0+u1DvCFg3QOVZfRBc8HqK+KZATHxeFZtOvTTqShNYGol6xcTDD
 PXB7uzpykCTrKa9iViF2GwbfgwqceYdyJaWHmdL8nk53QLk/OpeNt21rphKBaBx0ntPNKtUOKgB
 T7pljX7Lo=
X-Received: by 2002:a05:6102:f8b:b0:7db:2e75:9da2 with SMTP id
 ada2fe7eead31-7dbbf339967mr984811137.26.1797350656703; 
 Tue, 15 Dec 2026 08:04:16 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924269d64fdsm13617466d6.12.2026.12.15.08.04.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:04:16 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 2/3] drm/i915/hdmi: Allow fastset for AVI,
 SPD and vendor infoframe changes
Date: Tue, 15 Dec 2026 11:04:13 -0500
Message-ID: <20261215160414.1777848-1-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152539.1736889-2-alexandre.bury@gmail.com>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
 <20261215012727.785000-3-alexandre.bury@gmail.com>
 <sashiko-outbox-269989@kernel.org>
 <20261215152539.1736889-2-alexandre.bury@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

I managed to test one of the platforms that take the mmio lock: a=0D
Jasper Lake mini PC (display 11) with an HDMI monitor at 1920x1080,=0D
under i915. Same test as above, average and longest update without and=0D
with the rewrites (1000 commits each):=0D
- idle: 13.1 and 26.4 us without, 28.9 and 47.6 us with.=0D
- all CPUs busy: 9.1 and 14.4 us without, 18.4 and 29.0 us with.=0D
- CONFIG_PROVE_LOCKING (budget 250 us), idle: 30.8 and 62.8 us=0D
  without, 77.4 and 100.8 us with.=0D
- CONFIG_PROVE_LOCKING, all CPUs busy: 25.2 and 36.0 us without, 71.3=0D
  and 75.5 us with.=0D
=0D
So GCP and the four infoframes take 9 to 16 us there, and about 46 us=0D
with lockdep. No run went over the budget, and the longest update stayed=0D
under half of it.=0D
