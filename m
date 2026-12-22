Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BEA606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cUnCnLuW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A107810EA86;
	Tue, 22 Dec 2026 01:31:23 +0000 (UTC)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B5DF10EAAF
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 01:31:17 +0000 (UTC)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8f23e273f34so138583b3a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797903077; x=1798507877; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/YEkbV0xsZgr2LV4rmykAmgTRcJi+fw93JXlwkiw334=;
 b=cUnCnLuW3MDJk7ySKiC8dXOMfc8dvSBB1BCgG30yBZL2dMhl/SjmpYdmtzVG8od8PF
 /sauJyGdcXRUioIoogYsQXOFL9EDVfmPd1q3UFBw0rX4r6lWpB1ncTPPnrKe4qkbAmMc
 MH5rvio2JJLUyGcswqJvljNzQz9T/TLq1vG9f7NuCJ/URUsAGAbZdeWrvKOm+Ol4JBQT
 z/6WjTqElx0cFKF8ECL3SyvYNouhDh5wfYAm9rJ5cY6DRb6xSuaLJn4NapAYfzk/h0i4
 Vdsc4BnPJpZ7ngHHbYKNsscwlfWK4aikcIHmY3w2OQWqmNgKhMMMZcYV0DpXSClZKV32
 m7PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797903077; x=1798507877;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/YEkbV0xsZgr2LV4rmykAmgTRcJi+fw93JXlwkiw334=;
 b=BLn4qKeGIv7NV1R9o1QQkKqmlRZ6Vj8L1PKW0jgBSvZD1WDTTT9beh8S9l3cYEsvkk
 YQ50gpeMcektY7QQG0ZbomSAe4NgTYwECs2JmuCz+9PrLt09svirEyn7CO3pj0xFpQ2j
 upnK/fw5IqziXUOocnsa/3J1/nivOwfr4oqhCAQKaNvq8Nl/JYjiIlXMFmhcZVB7U3ta
 MlPbkklMptSAeMKobJzqMAijOjA+U9c8FFzrn2tesRkYlfeSsbIiH/FdsYyC6kpURxQK
 lZgrDGdjbf452XwT+OHasuv9zQ87hrQOorqFd/yGKbQEja/u6SXNdRn+FXznhqblB3p/
 O1NA==
X-Gm-Message-State: AB4q+uFjK7tbnvHYV3zWCWYQIXtkERO35gsxjSGZQHZ19M4B2Eb8Z+08
 7koIKFquO3mr9bVscoK/nJRqJ5HW1Sdiv8yhrtVs4NMGtDZaS4kxJf5/WK+iJuIoGyA=
X-Gm-Gg: AZFdTZfITaRMo78TCJfyFQBzP8Rmff82MLCwHXEXY/pf4rposMUB8GZYhzmEdHJ8pn1
 gRX3s9dpN//iJoAiAmd5cU0/2grt+z4e0Ap08mV29HqX+hKRNhew9bauj4iDlL+Nbz38IJgrmmB
 +mgrKYzdF+yjG6E1828SmmKniB/x5fP5k5yCXnbemShe0KfvLbhwKZT7PPahKczKPbFUzw55rHd
 ZHo2Q0KUmYQP4+FNUlPO5B9e4l0Uk9P2LozwejHqAUwlHXP3SXXDhyVuVdZbDLvph15WTIz21a/
 I1DexAboLTS6eE2/huuh89jrri2krOWolysN8OLBp1pJuOs8VSsHsYWYDnOB2wBi1SbM1xbE43s
 7mfFEhs7okudBdDXD7W+rljO+qWoZV4lccuBlFUovvKSUaUJFJhzfaI0snR6yY1dzYNLbCdyPdQ
 +OhpjMWNEEU2eNZNMyKLK6caIAIWLp75WHFRdRIz2MuAAaL3Og2wPghs+eXdXacYXxr9JUuCaFM
 /npH+Buip8Q/xNkbuYD0UDqbj4+bKh+QaOMiMygBaeMsL4XKtT7DWcwUMcalf0xC5Oyp25PqeF1
 wjdgMNSnIwcgXLyGidomixFPOPQtm0YbhsTG3b1yV4JD3seHt3uKQGq25/1moABi3XTzl9UG1fF
 rH/E+1Jm+
X-Received: by 2002:a17:90b:4a8a:b0:3b0:9cc6:62c1 with SMTP id
 98e67ed59e1d1-3bbbbbcde54mr521223a91.63.1797903076909; 
 Mon, 21 Dec 2026 17:31:16 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb719a2b06sm5501994a91.2.2026.12.21.17.31.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:31:16 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: cengjianeng@huaqin.corp-partner.google.com, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 sashiko-bot@kernel.org
Subject: Re: [PATCH v12 2/2] drm/i915/panel: anchor VRR on the highest
 vrefresh mode of the panel
Date: Tue, 22 Dec 2026 09:31:01 +0800
Message-Id: <20261222013101.1720136-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-281604@kernel.org>
References: <sashiko-outbox-281604@kernel.org>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thanks for the review. Fixed in the next revision.

On Mon, Dec 21, 2026 at 12:24:53PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can panel_anchor_fixed_mode() still select a fixed mode that requires pipe
> joiner?
>
> intel_dp_joiner_candidate_valid(..., 1) only checks hdisplay and
> force_joined_pipes without limiting mode_valid() to one pipe.  In
> intel_dp_mode_valid_format(), for_each_joiner_candidate() falls back to
> multiple pipes and returns MODE_OK if single-pipe dotclock or DSC fails.
>
> Picking a joiner-only anchor during a full modeset for a lower refresh rate
> either fails the commit when an adjacent pipe is busy or enables pipe joiner,
> which clears crtc_state->vrr.in_range in intel_vrr_compute_config() and
> disables VRR and LRR.

Correct, the v12 hdisplay-only precheck misses candidates which need
joiner for dotclock/DSC/bandwidth reasons. Fixed by restricting the
connector validation of each anchor candidate to a single pipe: for DP
and eDP connectors, panel_anchor_fixed_mode() now saves
connector->force_joined_pipes, sets it to 1 around the
helper_private->mode_valid() call and restores it afterwards.

With the forced value, intel_dp_joiner_candidate_valid() rejects every
joiner candidate other than num_joined_pipes == 1 inside the
for_each_joiner_candidate() loop of intel_dp_mode_valid_format(), so a
candidate which would only pass the link validation with pipe joiner --
whether due to hdisplay, dotclock, DSC slice count or link bandwidth --
gets MODE_CLOCK_HIGH instead of a multi-pipe MODE_OK, and is skipped as
an anchor. If no single-pipe anchor exists, the commit falls back to the
normal fixed mode selection, so a valid lower refresh rate modeset is
never blocked by the anchoring.

Using connector->force_joined_pipes needs no new plumbing and is exactly
the constraint the debugfs knob exposes; the save/restore happens under
the modeset locks of the atomic commit, so it does not leak into
concurrent validation of other states.
