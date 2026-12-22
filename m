Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C8B606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghqFwBM4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 466F910EF95;
	Wed, 23 Dec 2026 08:45:29 +0000 (UTC)
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com
 [209.85.216.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8ADF10EE5B
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 10:28:43 +0000 (UTC)
Received: by mail-pj1-f45.google.com with SMTP id
 98e67ed59e1d1-3bba839b6caso66740a91.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 02:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797935323; x=1798540123; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OfGY3xrAiYTAKtio/cQiNHOwK+JxMwxYJq956VLjJE4=;
 b=ghqFwBM416RIdJJ2MdZahGdjr9DuTvLb6fNWqSwjyPV0f0Sa/3v1vUfVibKoUeaG4t
 Ne8RoSH68uyllsHVXhZWXbnrns1C2Qee9L9VtJUVbOOlbf0LppbrE/eMXAx/ZKR4o4Pk
 WRZKOu+uE9SZGedTCbysk6/qZ/uvznryPNzQnVIhQ4Qe9u3h4lRz8UX4jyEIHdfA/8SU
 6DOsNShLkw97mNuCwgjoWHO7NUiHbyWB2v0OAOIHclx/xOQFaDawo8lKiZR/G6Kp7leV
 vG5TRanxDcx76n7ivQ1322DDyaRjOoQjEUXDw0afuwleIU1OQML+gDmfwhpJU036mAnf
 t1+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797935323; x=1798540123;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OfGY3xrAiYTAKtio/cQiNHOwK+JxMwxYJq956VLjJE4=;
 b=xTkctUPHuFGBVNiARfqi8nyXNPkpdVM8RHE+jmC+DQYyGWxIAjkhHmavfNFUgfzgvq
 4drgn0LlXAg29R96/xO9eGUvYkviwrgpVZzFEVFo+LrLyP0JUXYJlXT3ADPAdjQyZL0z
 l8dUbwLrokDVjutqckbxwOddQE6BN8VP6rC4pC+XaZy3wGcECDm003bzbCYM36ZfRJk+
 BYCtYTG1WyU3DH4g/noBiO1rpp/nfCb3BWiGsISmvWUP/c0lFOzJ6lRN/dRyee0+KP1H
 fcYuj6eKTVS9enjDXmSEzwU4Rh8phnCtulTEG/LfNaPgl5ViRNg1ZR2mNb/Mq6HE94zk
 RT+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErH+q3UAovTknqofQ2bz8rfXfL3oiqQqnuKQmTw1qLlqSjMUzAXWnK1SSRFnEAH4Y0reDWOzc+uZgJE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHzctbOz4B54kHrKBLguRiaRHysh9sBkTYpcJU+mZWfvRQ00KgY
 sCt3cvw1uIUsI4YhevbnvgbZzx83EJid1HxAhr/xu6/4YvJkeqyIXNgp
X-Gm-Gg: AZFdTZciQ5iXHk/7dTALgYQ/HWJnNYDoHzdFZSe1HjtT8q4DvAb2n4HGJZ9+1vsQq9Y
 5nHvCKJ95dtjWdzWYap1kcrGfqMJ4roOqxv4vs6Ane/78FEUQoEQXcpFAJSQJGZQj2EsucVbbTX
 tKLu3DdpIYsIMIpdJeM7k7zZ4kaAq1mXJvunfeVEprigmBjLtMoCKYsK7wHo4SGicS7TUXct6TL
 468/hOzg6AcfBqbXfedclZmZe+c63C2nJBWPSYkdHptdKdkOO8qZEXW2Pm6ElkbFuO5KU/ZcGVS
 Vs40NLlYPQuuy5agvHkGi9RWAoQCV+RDCB7ENwo+l1JoHLMM5/rl1Zoyw8qqwnHhefOKx0AHmFZ
 4L3hqMk15iuZ1f8rzgc+EJ7OqsmtV6xqqm6rTI0w/LTwtwgcfwF0d0V7a2kJGE8dNIQWbKKTSzS
 pzwQknZQRrd2wp1NimhOM1F6DjhJVRGw5Otkch7lEttbYRBmJyP4mC63jEyjn0Ba+9muOeSEBVY
 yjx46psjadESGfWQl3s0UQfwlJKdvPB6Qck7G0ub6//8rbxt3rYTyprWUthWcE+eeGUIH33Itmr
 1lncGvFfsGtuNlrEW/yc0yXYYjX0ew95+qFtd2vJlUT1sJsF1TnZ6LXkH6huS5whS6BXZ2zkDje
 64Ve8eyLTmh9TvRmvSVKNWTg=
X-Received: by 2002:a17:90b:4b89:b0:3b0:9e2c:9b55 with SMTP id
 98e67ed59e1d1-3bbbaf64feamr2499624a91.2.1797935323049; 
 Tue, 22 Dec 2026 02:28:43 -0800 (PST)
Received: from i ([49.36.209.147]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6a30cf5sm17600378a91.2.2026.12.22.02.28.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 02:28:42 -0800 (PST)
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
To: sashiko-bot@kernel.org
Cc: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH 2/2] drm/xe: Signal TLB invalidation fences only after the
 GT reset
Date: Tue, 22 Dec 2026 15:58:25 +0530
Message-ID: <20261222102832.175096-1-learn.rahul.rai@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-281749@kernel.org>
References: <20261221-fix-tlb-inval-reset-order-v1-0-345ba3e9df51@gmail.com>
 <20261221-fix-tlb-inval-reset-order-v1-2-345ba3e9df51@gmail.com>
 <sashiko-outbox-281749@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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

> Should the Fixes trailer be replaced with:
>   Fixes: 83a7173bacc9 ("drm/xe: Move TLB invalidation reset before HW reset")
>   Fixes: 9f9f09d40716 ("drm/xe: Signal invalidation fence immediately if CT send fails")

Verified both commits in git history; fc108a8b759f will not be kept.

> Can GGTT TLB invalidation fences still signal prematurely in two windows
> around xe_tlb_inval_defer_cancel()?

> Can CT errors other than -ECANCELED bypass defer_cancel and signal the fence
> before do_gt_reset() completes?

Please hold off on applying patch 2/2. I'm reviewing how cancelled
global invalidations complete and how callers handle send failures.
I have not reproduced the issue on hardware.

One contract question before revising patch 2/2: during an active GT
reset (including xe_gt_sanitize() through xe_uc_stop() and broken-CT
errors -ECONNABORTED, -EDEADLK, and unremapped -ENODEV in
send_page_reclaim()), should unsent global/reset-deferred fences live
outside seqno-retired pending_fences and wait for post-GDRST sweep, or
should callers such as xe_vma_userptr_do_inval() and
xe_tlb_inval_range_tilemask_submit() handle negative send errors
without releasing memory?
