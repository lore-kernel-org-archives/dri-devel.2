Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E0E606A33B
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLl+1cTC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0B6B10E726;
	Wed,  9 Dec 2026 12:33:22 +0000 (UTC)
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com
 [209.85.160.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3EAE510E726
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 12:33:16 +0000 (UTC)
Received: by mail-qt1-f174.google.com with SMTP id
 d75a77b69052e-5364d86f7f0so9679601cf.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 04:33:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796819595; cv=none;
 d=google.com; s=arc-20260327;
 b=jU9Od8iV/vfhijLfy8gQYo9Nk3KygJbpmkIqm2QPqmz0akprfjCko442ndJvCCtnOM
 zoc9j6qISi3TdAgbFLrU7DMvJwKIfDTPW1JlUKTMDVzhbr0XEN/FvaVE/N70PKJL2lgs
 o13z+oP1YvFTk3NaOOrSwhUq/5ptq+AoUkW45CwtwTIKwdtWBwvWX/S22w4NQprLJYzv
 nK/Do0rE5ElRowZqHSldbumurlKnKDdSil4XSLrAQYFDMIjho4xfz9DQsmVHBwR8Z077
 c59wvjdTkfNcHA4JQFZb6b/JjtElumdgM2u5OD1EKEfYhGauvVVU2Uci++u87C+L3CjW
 +zJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=SmZDnQw+RNEyStH5pkQdYF19qQscZZYGA0jE8bYnZF0=;
 fh=YcNiVbKEYbViFN6UlUtibbVfrlqr3Lj4MKsc9CSiyJU=;
 b=s4AcOQ6P+FpO8gLYL+Hq7mklROvb2xXGoZBOn2tMMp0LGy7GyLmFNvMEQpFdjGVKp7
 caghl1DkjhrpdLKFituxU5fdEuvozpEzawQN6xZsGmys6vD1uWIVjRuazasXP1FOuCFG
 oG/kP85rGP143DJPQd8C36unQnVCu4ya3SsLJ9aI/SgH0C83s0jA/Dosylgic+sSG1tM
 a85rWLjRo+lVjyVhbhAesoy+auopaW/bkjFA/WHJxhJWPFLTonMqmC+Rce0QFPinAUV3
 90lkvZDDxRHloIoLEwxcYCH9lj2Eg5dbCRsG5LaLruAPnYnrVDoCFljmoZ2VROAMV4hD
 NKRg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796819595; x=1797424395; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SmZDnQw+RNEyStH5pkQdYF19qQscZZYGA0jE8bYnZF0=;
 b=KLl+1cTCTsE6KwCUYsANaboJ2dpj9ng7ZOt6PS6yYmkmBcp+nGHKCg3/KqFGsUavdM
 cLTjGbw912nuG5EXLHcx73vq3Okwd6FiZxANriOw2QjAXmQJAeGQCrcuQpASre5uUc8o
 4VeZk8sXNFbj4jibDLkwe0T3Ho7HTGMD8BqNwDghlLHI05D5Mx1XEP1gW9JQSAKXrZvb
 idGC8wv/yRgUTn/C/LTZP5ACkQILPo8RAK2ymAddAvAqshhd0p2aCsY/NI2LFREOtnXb
 qKo5dwT5GikRKzvqnTwFkfkpbIn/3FPbC2JkydYz889WL54XGd8EP2U9+0kHpYmT7zcI
 RDEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796819595; x=1797424395;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=SmZDnQw+RNEyStH5pkQdYF19qQscZZYGA0jE8bYnZF0=;
 b=uut4zy3LqRR3hxiqIIyFmNSyGi06dZWxpd2aGLY6vE7meB+xLi8097XNvfPAZ5NgaJ
 N9LDEnyp/fFTP0j/8VNlbVFXj3pRXTE/IVX7xBkbOGIGfYjmk3g552obxEfs2Jl5fNDz
 g1vmM0SCgZjj1lTdX6LFSiv/CFSwMlTBxRcXlpo0fch3ji0javrgdLhA0gOI1mxTilcT
 kKx2fErbn3TJ2AF6xVp0+r2c3mCste2Z5aVJ4t1RjWX4yY91PIo6LhW9iO0I+iuxCiQJ
 jbZ+kUDajJFpdW1AxndHp6dKe/bRTO3m4Uep9aaGhQdsS3s8YBxueDZi96dPYgIV5B0L
 0tSw==
X-Gm-Message-State: AB4q+uE+tB0FQ5hAmfXbbswOKKVxN/h/31/1FxC7cWKtiMg7k6Uvy0pY
 PMtkdzinAK0e0S6W8xzNPBLgNYt+zyS5K6ddOTmFNXSgQDlImmQc+A/ccE3DDmrcu8yVGlWlMnN
 Yn2tGp8YUJ4jo+I56rh2sn4c3/qHJfcT80g==
X-Gm-Gg: AZFdTZfRo6FnWNNXXr0npYB/byUPQ+JpH2cPW3p7HllDV7vKAluQnZmtZ5vqg1mkJxA
 OeI7UuCa8zktPcaMtJEkWipqQEC8s08J4kVqyacPyhStn58xoT1OWzVTy5/W6prJMx4+ftuwXEt
 X//Oo8dS/x0+2mmAAwW7OPxjr92hbc6gUvTJoneLFDZDNHj3twnZuATpKhIU+DU6NmHFUti6n/I
 lIB2iT3AjBx+YRswIQjBL80Ta9+1PwneKm7Q6lTZmpwOxH/kAD86D+MJOh25wDpbdtJCblDBDxk
 WXJ6oPO+hgS1usTsnDj49jmvFagEgdBa4E9oUJO9C1St9dKdAFsq23K8BHJcNJn+NEatoOD5Jtv
 CH7ZQvoTn72JCuA6HccyaMKWE5v6cyAJZs3RTpDlonAFCqRIfq48ZdACRvfC5HSyN86EW5w==
X-Received: by 2002:a05:622a:261a:b0:536:83ab:68e7 with SMTP id
 d75a77b69052e-55e7d8fc598mr30042231cf.7.1796819595202; Wed, 09 Dec 2026
 04:33:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203143607.7351-1-tvrtko.ursulin@igalia.com>
 <72b87606-92bb-4979-b56f-fce1c7684846@igalia.com>
In-Reply-To: <72b87606-92bb-4979-b56f-fce1c7684846@igalia.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Wed, 9 Dec 2026 13:33:02 +0100
X-Gm-Features: Aa3M54o-c9YKpVCw3n5rGxeqWuCBsULRN4NwTU6Dz-ZnU-5E-9zOMaPab597CWA
Message-ID: <CAH9NwWdVrzAgdmqdP9pcdzKUuRb4zjJRe7VWf2vSqaJ6Q95SwA@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/etnaviv: Release context id on failure
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com, 
 Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 etnaviv@lists.freedesktop.org, stable@vger.kernel.org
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Gentle reminder if anyone is anyone on the entaviv side would be able to
> give these fixes a smoke test and r-b.
>

Sure, I will start with the smoke test.

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
