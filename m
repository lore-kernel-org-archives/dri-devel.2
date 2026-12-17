Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3429E606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OJBNPHG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F28210E587;
	Thu, 17 Dec 2026 13:57:00 +0000 (UTC)
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com
 [209.85.160.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D28D010E428
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:53:49 +0000 (UTC)
Received: by mail-qt1-f174.google.com with SMTP id
 d75a77b69052e-5603d476bc8so6988781cf.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 01:53:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797501229; cv=none;
 d=google.com; s=arc-20260327;
 b=pJPeNuaqu6DXZAqRKxVhC3rwR0ukzNtvaVEo93WmOAuuQ3nYKVH9px2vGtqCcXBL1m
 oEOmp6rArB61z5aNPIdbqJ5SAlugt08wBdxkRZOEe9Am3YCPAnNNN8MYyH7wrwV0oB4V
 OzK+EiZkk0N2SbuF/8QPzTumMM7yI/MyK13b1aT2fppKGYuYwRPPdE3Ne2isV40AYHlY
 T8KQi5JIaRmro9NmppkwuFeUawhwNNFLhCa61bfYDF2UJ2Jif6+FR425YLOkFV2GD/+g
 35iKNwqkAUusE4KGNyWgBQYvcG1S2XkTTq8LYIjGVwrkVn42QSdgPXo03i9q+pOf230S
 FjmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=2ohzEvmPbqaFzbUtDI0RIIqsHiROHutKm3Uaqj/+om8=;
 fh=wk+hXRmgoHp89ebR3ZgTwnLgzB0X/S7+uv0YvIaqjFQ=;
 b=ZlvbfduaQjtw+9wxiE2dLGqphaRfcKUWbpYJitBTGdGUkqhZ0OWTRcA6a5k67SVqBi
 7dqZ2yB4/MpPXXF2NYb1KBPiE4O2zks216ypru1ff9EcQ+89x4XqpXcH/kwFi0JqG/U8
 l7nwz4GnNwLJCGIbH3NB+oPfihww785UCdv9549YfwxId6h2/Kw9xC31ofPHXPneK5db
 BqiRx+Y7p5aXDJjpRdOA90EklcY+3a7iO/9FLeFm6eibM7ZGBYu7SfgzbjiXw33Mkx9q
 sDRe/LHNOU2XcnFtFlWJuvQgcThsF1xKTKN74eGU8OZfonf8iRK26pyelM82Y201igzN
 1vng==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797501229; x=1798106029; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2ohzEvmPbqaFzbUtDI0RIIqsHiROHutKm3Uaqj/+om8=;
 b=0OJBNPHGB+Ujg0xRxlJDQkovC+Jisv6RjKnYsQASaAlend8QcOSXRIuiOLlx6cvlvX
 s1mxlpgQtkpYxzqgokyt+ysKc7186m5ZZi5gV+7VlvzJqcPn6mm02ACHRrR74+RYfmWP
 egfJ5Yl9XaTiSegZznNGlXte2vbD+l0SffyFSE0wxrK5ychmxlh7d7HabM3yAOzYOVHi
 7ikrl+f+hFK3gMtYP33xjrER01/c6XQsfOMGs5wc0AhEVdOKWdd7gqgOTe+uS/hL8x1+
 w+lPfc6rb2D/lEIGurkyFgonYYZK6uTTmXmvIhlfuzzllcfI+ueU8JMy86BByzkwTXDl
 pAyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797501229; x=1798106029;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2ohzEvmPbqaFzbUtDI0RIIqsHiROHutKm3Uaqj/+om8=;
 b=NuA3oPFPkkhcGuqMRDLFH0hwDwdnaTTJ0+WwyjExXI++trGbATEAcyUMP4y9cRVfkq
 nbWlkExeAIBRDJyDs0weNo0l7NRIdI/YbYEyoDUXxNbHBOTiTYcs44omsxoZK+ICSH0Q
 xiXXljkzu58NZzAlrhOD5ngnzWSfEfmPIOfiTidzO/tGL6MfzkuoKhCNgzEchFVF4KGB
 1pXBUrUgMBfaU7DTgNiyYg8qzDx32ukdsB1Z/afE9tRfyDMORJpNftFMEeMZ0/shVNhP
 vYykOiuYWdnVqxV7MLYkn7NruX5H8mVjkcSj76NUk2A3G4rmIvM/B+Tcf4QInLUdel4w
 Wclw==
X-Forwarded-Encrypted: i=1;
 AL+hErFPUiylZ0OQKAE5gX7jVsXu2JQxNMNR5HI8OSBQUKJcX2ueEugvvPoOMCSOcDJAM08XqoH89/ksNW0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uECgbEfgJADLmLR+jT3Nqwit5ThRchxKNiamrrGQsLwhut1Cpaa
 RmIoq+/wfzKg+N/j0fqLNmQwVfnd9lCPL6hpsV7cIby52QURtVKZkEfg0hKLnXUTj73Rk4FKB6r
 ie/jvcv9m2jvj2+BT9TICBKyk0PTjKSs0S/KM
X-Gm-Gg: AZFdTZcVZ9o8Wf8Ri8VDnGo9DR+6rvf9j058yDkOXWC4NLy26LV/Niw5YWntQBMBS0q
 5sswcbBlCusZkwszcH78afk0kSku64qep9jTVp4zJiRfvD64qmWU4+QMdVayYQ2n4BGWqMZvz8l
 D9DlMnThjhBF/cffpGe4AdLtzZp75PQVxjNa8ilGCIa7837Rbt9bipd/3vl2YZtWJn6nbTPZnys
 Eq9eE/Dfe8VhUcDXBzI1St+bVAtO7xjEOe3olL37ZRAd84cpR4zGMgXXr2e1eJN01CUWNOJPf+q
 Y+xN542ANhQzgAxMsj3ZuA5QABrgOpQydBd/etR4lYRkLpdKLBd33eLkQEGzx6waaPKPyxHgTj0
 YOIOYsWV4WJFrLr02ASHfs6AVRxFASZmLfSakWUAx1Q5BWSXwBWI0Sm/sxoyL73ZM8W5lL9Utt/
 y8EUmlYii3ACHa4jLiQat6jq/oDaBEQgUtuJ/wiw==
X-Received: by 2002:a05:622a:350:b0:55d:2cf5:4231 with SMTP id
 d75a77b69052e-56050848de7mr19429571cf.3.1797501228574; Thu, 17 Dec 2026
 01:53:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216164442.1778955-1-pavel.ondracka@gmail.com>
 <sashiko-outbox-274765@kernel.org>
In-Reply-To: <sashiko-outbox-274765@kernel.org>
From: =?UTF-8?Q?Pavel_Ondra=C4=8Dka?= <pavel.ondracka@gmail.com>
Date: Thu, 17 Dec 2026 10:53:31 +0100
X-Gm-Features: Aa3M54o6jW1rJTnd4ZgqNq6XBYpeW1CMA5wqjm-xmvigsqIYtH6tFmRi9ap8Dfo
Message-ID: <CAA2dy43BvdNM_LsxgT5_gaWqYxZzfN+BjmoxN4oMtYZCywSuJQ@mail.gmail.com>
Subject: Re: [PATCH] drm/radeon: Unregister the DRM device on PCI remove
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:56:59 +0000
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

=C4=8Dt 17. 12. 2026 v 9:18 odes=C3=ADlatel <sashiko-bot@kernel.org> napsal=
:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] drm/radeon: radeon_pci_remove() unsafely tears down rdev with
>   open fds/mmaps
> - [High] drm/radeon: radeon_pci_remove() causes fbdev NULL deref and UAF
>   on close
> --

Both issues seem real, but currently even unbinding an unused GPU is
broken, so IMO the fact that we are not really handling outstanding
users during the unbind should not make matters worse?
Pavel
