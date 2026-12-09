Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B24F606A323
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSzKCGDE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0135310EC8E;
	Wed,  9 Dec 2026 20:25:13 +0000 (UTC)
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com
 [209.85.219.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52A6A11265E
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 20:25:07 +0000 (UTC)
Received: by mail-qv1-f49.google.com with SMTP id
 6a1803df08f44-921365696d9so11549316d6.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 12:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796847906; cv=none;
 d=google.com; s=arc-20260327;
 b=Z1yXQsIJhO14M8yT8ed51VR4HM2KO22avY0l//e+m7+cRi76M7D0MAOkkaLZcvcRP3
 L+B+px4lKqMgfagruUPmW5yaxqW9W4FxZHcgdcY8z0gmmhLoBHCnLOg60R7xXYcafaWD
 tssIt8P5RnHu4FSdT6RC4YGJl6hiCrPdznmOFSlMVV5WyNu1OcsSNhVhlV7gShTSmEBM
 3gPDmsoQf5xrbIqMZTNAQgFqqThGVOd0l+8LayIngYQkqDqB7UuOSDXU02QLIR+9aY83
 qy5zu0O7JCOSjOp+OuvGvUh9nQUJoaqX7UVPnKsL3x3ThOsFCmSF4xRWCHen3ToAOpBE
 pGlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Bd8fQJdTB60iQhwX6QXVCkEP+ndgLUjEMhHeK2vpOs8=;
 fh=YcNiVbKEYbViFN6UlUtibbVfrlqr3Lj4MKsc9CSiyJU=;
 b=jiG9xW7ZXIF43rhelPVxWBNmRPspunKMq2rd8SaY5YoFIDAGezEX0H9bK/UPiy/Rx+
 WqXaDArR9GYfT5gOqBut2MjXFHVL+iaf07FBaFggAbB6yl+BMQX/PgB6GDrkRB9ZKb+s
 MuajD3ysZ6H3x/UHfiiLotJMUmOGsoBz+HdWOQotauqYhkdOg9U5tx4zZv8VZ1Z98dn3
 jjNQlIxaa7V89Fv9u7931IN7Qw6BEYKhk1Mm3qTuroQRVmpRDAfKLUXbKBnyau9+s9A8
 yX93rGHCT1JUHyf6XaCcyJ33UcW5uQBC5ZA4e1ku1ocSrU/o1iTI5BcJYM7iTxRbqjUt
 EAwA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796847906; x=1797452706; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Bd8fQJdTB60iQhwX6QXVCkEP+ndgLUjEMhHeK2vpOs8=;
 b=PSzKCGDEF9h2NY5Zpl3ePhS+yzwAqvIUNzC0uELjvPEDpCuOnwDyxW44AVGbK8IlMv
 WGnIp8vDfYqfqRQD7pmI2tUwo5iVAX3gqN9kc0JYWu6+dHtHz/OOcdt5LoDnzYxnibDh
 Ev1V3MNeCQfs4R+0xdiDdBwnQvXSBen4ZvmDunqEWihx+2wjsYDJHn/aPPeTXbICvuF9
 NFj8mswbWepUjICvFUEIgpJpo6nBrz/55lva7bfC18dW+pR6w2JGKhFaDp6Rs+DeG4hP
 KFFjDHBVNAcJRd9liVr1LrGI7uHyjS2VdcGi+xALHOk9XQVfVNGEH8P62fBQXRwKLMkp
 HFVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847906; x=1797452706;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Bd8fQJdTB60iQhwX6QXVCkEP+ndgLUjEMhHeK2vpOs8=;
 b=n23ABJXC8MEcyNpLaeWGcvt2oE124yEUEjr9LcSIofwlX0Ht1HVZzWRpigGeiI1cn2
 Uatd8t6pu9w9XB9PIlxKmyirVF9jfb6eKkTzJ6KmkuXZCQEQ6yiMvkVnt+FT4VpwpKn+
 5qmIv/0Lv1K5yVFqsMyARk55i6NaxYNqUOOJho3k/1A3rWmfpaCN3dJJOZRlHduEKShv
 2co93ai2pn+B9q698EgSW58MdxA5U2k99U7mZgyqcc7qLvucCfbJruceNZE/g9AMQuOJ
 0+FU1EaaL9JJzrF2xvuk37MfSInCBElhdBvT8eIIeeozqOMuwkng1II2WVSCpP5KcUdU
 B8PQ==
X-Gm-Message-State: APuU4Z8q/yqc/VaOsh+BRYFwz2jSLk/8wUkgdO1nVF7tA/0RJuc5V/My
 Gzk9b4oHklkovdNpktD5HaK6LcJOr+DFzFxJkkmWj3HduXXHPrBt9sWf+L7ROr3mOoiriY9JE3y
 hqxfpcGw70a2sZz3QY50QMHbFhBFNGbo=
X-Gm-Gg: AZFdTZeNNiL3T7MVfamAu3vVc8rgacneTzjgSx9F9FCJo/SuCvqHVxIqfjX+5B3wKJj
 A4+AAQjCX9UoSEpyFlkm7Qw9Zg6MLER5syGTIcMbyy5vUCVdtRTCSQUeiacJw8aaoIiQa8Q+ADX
 8CSPi25DHqQazylKmkFocdRhY3raWXUTvL1nA7pBG583WJdQfVDfIXi2bcH1GwqVUKUEMoPhIiE
 BqAFFvG7e2Ajsur1fiET8fdQz/xMBHmeTMEHXYqDuV80svowgArE/IdNXsDkKTxH0kX4rBnKvED
 MpxoU5er199IlguvmlQHC53Tkuw0i1v5q7Nk6+wYmpDykE7ahEgpqf4r9vKYAFZMEHXCHFcwxZ7
 gvq0jwe65EApgpeG/jENp+U9FIiUy9tFEA7dfZBoF+seLYPmSqjbiOGer0141Du7whRvuIQ==
X-Received: by 2002:a05:620a:44d6:b0:93f:2cf4:e6dd with SMTP id
 af79cd13be357-94ac2f26a9cmr734103485a.51.1796847905926; Wed, 09 Dec 2026
 12:25:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203143607.7351-1-tvrtko.ursulin@igalia.com>
 <72b87606-92bb-4979-b56f-fce1c7684846@igalia.com>
 <CAH9NwWdVrzAgdmqdP9pcdzKUuRb4zjJRe7VWf2vSqaJ6Q95SwA@mail.gmail.com>
In-Reply-To: <CAH9NwWdVrzAgdmqdP9pcdzKUuRb4zjJRe7VWf2vSqaJ6Q95SwA@mail.gmail.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Wed, 9 Dec 2026 21:24:52 +0100
X-Gm-Features: Aa3M54qlJjVpa1VcHMveWvUhr7AkvpXqmPQcmF16EcqSeKWww0MIRqMyNJMY1zg
Message-ID: <CAH9NwWeM5qLYZGs-_eO=YMY=NRb4SdjE9YqJC9Hy7P+cqYYv-Q@mail.gmail.com>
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > Gentle reminder if anyone is anyone on the entaviv side would be able to
> > give these fixes a smoke test and r-b.
> >
>
> Sure, I will start with the smoke test.
>

Reviewed-by: Christian Gmeiner <cgmeiner@igalia.com>

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
