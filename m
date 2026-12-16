Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A84F9606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=jtflSFCJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62CA910E9B9;
	Thu, 17 Dec 2026 08:04:23 +0000 (UTC)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com
 [209.85.208.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0876010ECD2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:46:32 +0000 (UTC)
Received: by mail-ed1-f48.google.com with SMTP id
 4fb4d7f45d1cf-6c7627eda34so2478045a12.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:46:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435991; cv=none;
 d=google.com; s=arc-20260327;
 b=pSqTyCYY+hUGgjbPg1ABIxbb+p/FIZj5qRZxQCOO3VPXIt6KM4p2zVqiT+mgauC+sJ
 VI9HN+AFep/VWLpPJHckie0gU4yLb2gLmT80VOZKZylEPPkbi30yns7ak4jgWuI2oGmb
 j/ujB3lPT+lxDeeW8/bpLpsj1NTz5wbhqU2xoQ7EDUNLBLp2wmaQW/ZwC8Iufyf3/xLA
 Mk1J7ITWt+rFJirhw/3oMzdEdRXLRMCwVo4JHIYIYgN/t7E21BxYkolFXNY8UuJplnRa
 N2OsQSpHkDwJ/ovN21bOEz/wMB81jDszblQu90x6NpyUmOD4GT7345xdQ2/9wB976bml
 S4zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=liM+R3MyO8hDhpz0B3+XCYuBrUTT1A4yjSkODbOiEuI=;
 fh=6d406Ev6Is/zrrbFr0IvyUh2ajZU/LMxO3nE4piAAJI=;
 b=XsWCOyJJIi4ota31d+54PmIeWR/X2YuTdaPr64FsNDmeWBGa4xDzD+Cp7aDpIi+JJD
 BWXCt8UC8wd2QrnfSdz6YyK/CbcMJuGpeWf3fM/O5fQu8fbya3KOTAhcgIvGOgnBS478
 HvArb4x+zBEGglJCsOWHYb6taCy1fX0LCOD0+U5KoM9WMk3Y+HLuuUrzEbSm5vmCXiw9
 YA4VFaDABTZftdufKBEBqecDf/cLXhINJvX4l/fqk9m4KrcsmoVWox9AF9PeIQ4TTnBx
 YQ5Ol2ODT+CqzmEwldK0tW2CJ2V7FHDjN5Z8hKaBnzW+z97FSs9QrJlfpSx/uyAXJ2Dv
 EitQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=nadox.se; s=google; t=1797435991; x=1798040791; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=liM+R3MyO8hDhpz0B3+XCYuBrUTT1A4yjSkODbOiEuI=;
 b=jtflSFCJYugMmMsvrEQqS40J9AyjqNH6c/rBLw6oB3G+zyqEGQZDF0lEZWRxft2UrJ
 vS4p0ox0j861rSfduUNgTLqbm4ufMyB7XN9EbbMhOI2R98dJc1FTpSmQWpNr23I8i97o
 mmCu1bRgRBkjRaohcW/wzd9VclxfGNnKXho0Y6gh2fDDe8RV5HL4c2VvkcZhr/hNW31y
 bKAdWT3Giz/kqmqrXj3aH2uCBfaDqKWXRq9yZ9zXZMx/gkht9gpzy/Aaf4u1xizMlrmp
 tSxsb7uTSAzzbn67zUdMDiBwMkuSk+wRVbBRf8fq+g2NgmDhpHo0F7A1PJVvpJKfNwmF
 lgqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797435991; x=1798040791;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=liM+R3MyO8hDhpz0B3+XCYuBrUTT1A4yjSkODbOiEuI=;
 b=JSPLFhrK+BJItOyjDbJrl1u+ySUEB5Jkq5z3kw7Lg4kJQ215BtQH5tyG5q5IqUVfKQ
 BnLew1L5ssTOqJPj5BFryqiSP2rMskZFS3twtC3CTb2grjALk/3fEFcCcP6XpMSlWO0o
 8DrdESbCXs7VCN/Wgkw+pdMttr/QcFNmwrBWRMPlxZqEnDwc6LMS4Q273+Nv8gh+Wu+L
 ES/8ORPrL0mvA1/5U7/aoxTEi0axpUFwuxqGp9QyGZwvx1eNUIwR//69ZO+B2LT13PQN
 XCYseoUbeqGxDWRWzM2Z/+PFUNN+lqaaJe6EliNiWSgut6xg5+GqABnPlSYeogotnDps
 ohuQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFDIjbtP1kodXWeb0mnrJEoQtAcc0IiWJtoRZ62lxDz11ppi6FTBCiO537zE6rdVuKWidgjbQeLBic=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG4UgoZj6ZwxRx1U2MmTyIiZIZjjyeyyLxnAyX0FIhCH0+LTf6I
 Y/+8A5ta9IX1HJR7pZSRey/AA5LkO7ectttrcTovjrwYUU9zUDDf2V2umu5OJuwG34t+tDvFJsf
 6IKdHn1b+vHPLqRwHHsXQzYYgssDktyg9gfxfQu41
X-Gm-Gg: AZFdTZcky3HgA4wY+vQmEIx5HwESUGYK5TP+yAAL7SyZM/BJRhaKPVUM1t6ZegL61t6
 j12Uta9YdNakwP9hR/9+soss1J5q6CWYfD8KrSQJB3RRBIXFr0Fp1SrDstaaocOBcxFMBU+aAdl
 eWx97VudYwFmAhgW08VqShL076e9LFyD/9xzwPHN071LZTfGUqhvBvbCf4yNDMR/ZNP39kRXzis
 bOGjqyV1PbqHS7v2cOk0kFphq5nhN59hTSjjmnhgLm8JYgt71RtcZYxhvIsmIRpjbuEIFoiQzsP
 DZzcQBrw7v/z2TODwfs8csghoDtkaznjApU+XF+aLWjuWLYEFJIOStWf/Xg2x5kI/yd+o4V/3Uo
 8lYgES7GlQZvqZHy2Yzub5QZzAQ0LjHyq1OOifCL1e3izkgUgNOwsDySQ5VZ1VlwWhdHAK/377r
 uXU4RcuwrbDK8jiQDX/RwWg5sjR06qoM/+oZDOZtnbAUa0OUP0Y5z2M3YZ+miO4OmHx/QD5k6FJ
 +LR
X-Received: by 2002:a05:6402:c4c7:10b0:6bb:1354:220f with SMTP id
 4fb4d7f45d1cf-6c934777422mr1786083a12.36.1797435990552; Wed, 16 Dec 2026
 07:46:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
 <ayFwANyYfKsZjL6X@houat> <ayHVL1xZ4MGd1wvF@intel.com> <ayKTmVsDMMVlN7VK@houat>
In-Reply-To: <ayKTmVsDMMVlN7VK@houat>
From: =?UTF-8?Q?Andr=C3=A9_Jerleke_=2D_NaDox?= <andre@nadox.se>
Date: Wed, 16 Dec 2026 16:46:17 +0100
X-Gm-Features: Aa3M54risl1tJwG-66ZzUiNW-_hBNhTCb5n6gzIK0ljtqvn0WXZkDYnmGIJchsU
Message-ID: <CAMN5SjazqzCqioA7FN4boaGH8mzu0qz8EFkm8wMFZkohandweg@mail.gmail.com>
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
To: mripard@kernel.org, ville.syrjala@linux.intel.com
Cc: michel.daenzer@mailbox.org, nicolas.frattaroli@collabora.com, 
 harry.wentland@amd.com, maarten.lankhorst@linux.intel.com, 
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 02:37:38PM +0100, Maxime Ripard wrote:
> I'm not really sure we need to push it to the drivers either. We have
> plenty of drivers and the majority will screw it up given the chance. I
> don't dispute removing it from _check_modeset() though if you feel it's
> necessary, but we'll need another helper that most drivers will use
> without thinking about it.

I think most drivers already have that helper: it is
drm_atomic_helper_connector_hdmi_check(). It sets mode_changed when the
output bpc changes, so it only asks for a modeset when the new max bpc
really changes something.

I went through all the connectors that have the property today:

- drmm_connector_hdmi_init() users (vc4, sun4i, and every bridge driver
through drm_bridge_connector): they all call
drm_atomic_helper_connector_hdmi_check()
- meson: the range is 8 to 8, so the value can't change
- i915, amdgpu and dw-hdmi: these attach the property themselves and
need their own check

So only those three need a driver change. In v2 each of them gets a few
lines in its connector .atomic_check(), and the helper change comes last
so nothing breaks in between. For amdgpu, v2 also covers MST
connectors, in dm_dp_mst_atomic_check(). I also document in the
"max bpc" property docs that a driver which attaches the property by
hand has to check it.

v2 adds KUnit tests for the HDMI helper and for amdgpu. They fail
without the change and pass with it.

I tested v2 with i915 on my ThinkPad X1 Carbon Gen 6 (Kaby Lake), with
KWin and drm.debug on:

- eDP, 8 bpc panel: max bpc 10 to 8 is now a fastset and the panel
stays on. 8 to 6 and 6 to 8 are still full modesets, as they should
be, since pipe_bpp changes. The panel no longer goes dark when KWin
starts.
- HDMI monitor: max bpc 10 to 8 and back are fastsets, no modeset.
- Two DP MST monitors on a Thunderbolt 3 dock: max bpc 8 to 6 on one
of them is a full modeset on its pipe and only a fastset on the
other MST pipe, so the other monitor stays on. No warnings in dmesg.

If you'd prefer a small shared helper for drivers that attach the
property by hand, for example drm_atomic_helper_connector_max_bpc_check(),
I can add it and use it in those three drivers. Should I post v2 as it
is, or with the shared helper?

Ville, I left connectors_changed alone in v2. Renaming it to
routing_changed touches 23 files, in the core and in eight drivers, so
I think it should be a separate series, not part of this one.


Andr=C3=A9
