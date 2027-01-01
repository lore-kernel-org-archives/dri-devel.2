Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BF7606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 21:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vjzLgrbr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9A66210E2C4;
	Fri,  1 Jan 2027 21:27:15 +0000 (UTC)
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com
 [209.85.160.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9B3310E2C4
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 21:27:09 +0000 (UTC)
Received: by mail-qt1-f177.google.com with SMTP id
 d75a77b69052e-5608e3fb864so107347861cf.3
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 13:27:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798838828; cv=none;
 d=google.com; s=arc-20260327;
 b=ZxWA2ivThMM16un8CfVwr8gYoTJgPazES48RAumKX5cNIpLTdB4yrkXerTwUHF3Q/X
 PNJEaUxBelHm2Xcst3gM8zih1F5X2T62Irm+0ZVgwoDPIHuCQ7floiMM0c7zf9xuZrmI
 QcOCsZoIo3uHHJ6hv+6oUc4CXrulIgM/bqKm+V5w5ALT+b/IutKXlwfr6w5gkAxgh3YB
 9971ijCu1luXOnAO2Er1udogsMLvDaUm/P0vWItaAsPL1XcTmx2U9dVTCg49df/0+dIN
 2OB4ObMzlflq3aHa3OXsyRzlD2wFQnfHqvarCewByzZla6/i9UwJh9pTriwNfR4Qa8An
 fbaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=FzghPGh2R7QsoiK0PEURh8QteFG9LKopJaxR5CJQciQ=;
 fh=+za2AatiIQkaJaikIa0AHsv3qPsepyZ/leftFGMx6UM=;
 b=k86ra8bEz4zbEc6I/7y0mVn5neAYHoAyPkC/KxWRPC1+lfQt3Y7buVRS9kGXTkKAZ7
 ktPntTzMbyVw/uwevHIhpI89WtxTnVX1mnjDCbUckmN54KKfQQemqhH24tq4m/sk7XQ6
 rvLXi5qKBZ2Ej+OWN7zgrmn+M3FLdsdeTqENxc5I6eRiGvBVLYit/fSvUCUEDEZinMMh
 xzUMf4jsFqFR+xDsY5Df9MZwmzgaZrZLB4B/MpVgfI6hokY9gY+wHqs5CSxkbFLgHUvq
 eMEilQu3RkUByoHjAdIH5cXBOTlqOPoBOC5sfosThTVAWQB7Z5LbttzJBwCRCKWTfCE+
 V5Iw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798838828; x=1799443628; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=FzghPGh2R7QsoiK0PEURh8QteFG9LKopJaxR5CJQciQ=;
 b=vjzLgrbrUr2ihEzuCypURe2UrHQHFfXnvfmF58SSO0SFJwE7mrKD0XIeIEDoZlKKY+
 O3yyo57RGu/fFyasPMF7QOm7RHfIzRxCzH4GJmv0GrNJDGXRO/cT5R/lVXivxd3kisQH
 ztjJsP3wtgJz5EPJLzVqwA/9X1X0P3NXWkEO8tkT73zlAAjum7lwL7LD4wAR9tkyckzM
 EY4rlfO2uLAg86AJ+5fsP6uJL3mTRmhJV/X/PBMctpyZCFwaRmZNEVJ/g/TvOCHfKqqS
 QonYxj0lZCHywda2jzQgOBoIIw2hSuf/HQe6kvgVIVe1f8JdOgxLiBP/fj47T1Z3Qr4x
 IU7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798838828; x=1799443628;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=FzghPGh2R7QsoiK0PEURh8QteFG9LKopJaxR5CJQciQ=;
 b=LFDK5uAofnCfT64T8GvEz7l5xCmnIbk68D89kfnnetinw1CSIJisKZBTdV7t+22m43
 Y1nBsh9mRR1BRw3kipfXMQhX/oooX1UTW4Od1yjK1Cm/eJJSZYuonlOtIw6otFwb7xUi
 EKEtMMy4rngR0gomPiIp/S04+Cu5BeTnJ0bFlOFNzFON/JXdVINuJIR+BMQynb4Hoj5z
 0skjduqfbrAxZl9B1G3lTzR/nXuOcl2pXeSDqRGLAdqD3Vh27MdLLmNLu/6DrMkM5KRU
 46aUjz/vzwXrphxcfmyMjXmnLtcMEjTvigXyDz04aMg0lo4yJtazx9K8UOhHy2zcc2jp
 5jFg==
X-Forwarded-Encrypted: i=1;
 AL+hErFF/kwaRuU6EJjb5rFqkFttHQzCVumR7Z2nqvhYKg+qyJx3vOWLUYPRmIcbQBFHbggzQQFHDRKPqO8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGn5oQMhKJUCU7ZXu+LeTaVfCzUGPQF1KjmjSswEbyqZFo3ucS1
 wktgj4c4lyhww7jrH6LhxKDrTww0IruDYaeRJYdAYxas5J0h9yhVlKRiNHuY6kIdmBvkAxjTCNt
 iefnFR+B8lA4BytQ0/Tww6D3rYs6Vm44=
X-Gm-Gg: AZFdTZeIT26HMuFMoxEADvfvdfNlzqmoIBlHilOssjkUhh6XSQiLKEykcTaTuTNiBM0
 aTdorKCOkxlGtXwzQfA4JK4G6SZ8UeeeBs3Lqcvq6MUsc3YesrHmzvsaevufyoZOwvgxwfAm9YX
 GS9BSiWAlz7BPcnkfYXVn9jgHVaUAvLlBaVHFWaR/a5Xc1NSO/U4LMUSetl/vPzS7NXLvMrFpUu
 qk2pmNkINa9xLl/xXMiVvazolJ/Z6FA0LBa//XiTz+d3gbXwF9Wp2wDFLqTrDh628zpGwmReW/i
 RdT0h+402hM6zL4z2XoYLGqnzwZiIZUD/otqlAW/luGqSaRyOYX/P0o5zX66IKLnP2fZvObr3Jl
 ZyyeIrFjBFz4CIPKwf3PjmoMJOjUy8gxyoAsywP6s/2J+TQ5m9BtaZF5Jszz8K6tAWZHzOmBcNZ
 /WxOcVlzOcliGjnaQrv/R7J0GdVchjmQNbwVq0RCVb6Tw=
X-Received: by 2002:ac8:5a10:0:b0:560:6264:4e0c with SMTP id
 d75a77b69052e-5608f3c0409mr608695021cf.10.1798838828446; Fri, 01 Jan 2027
 13:27:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAPM=9tyRpr=T7hbpmSwK_6xF3TmPoP1Do2jddb7pp4=rRTxdtQ@mail.gmail.com>
 <CAHk-=wjcGi4jkxY-SULHnBCLOH3ZJaATnwJ53VuwVPzqys1iAg@mail.gmail.com>
In-Reply-To: <CAHk-=wjcGi4jkxY-SULHnBCLOH3ZJaATnwJ53VuwVPzqys1iAg@mail.gmail.com>
From: Dave Airlie <airlied@gmail.com>
Date: Sat, 2 Jan 2027 07:26:55 +1000
X-Gm-Features: Aa3M54pv0TMupB617pLxP7vnQU0zdoGogefhIfvngvivDSkilxHVBl7flI4LFfY
Message-ID: <CAPM=9txDowuwFV+ZNZv+=7SjMh5hdyQF8BCEhs7a3xZrHhCHRA@mail.gmail.com>
Subject: Re: [git pull] drm next fixes for 7.5-rc1
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Sima Vetter <sima@ffwll.ch>, dri-devel <dri-devel@lists.freedesktop.org>, 
 LKML <linux-kernel@vger.kernel.org>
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
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 1 Jan 2027 at 09:40, Linus Torvalds
<torvalds@linux-foundation.org> wrote:
>
> On Thu, 31 Dec 2026 at 14:47, Dave Airlie <airlied@gmail.com> wrote:
> >
> > This is the I've no idea what day it is pull request for whatever
> > was sitting in the queue.
>
> Should I be worried?

The days between Christmas Eve and the 2nd Jan become hard to lock
down to normal week days, so doing the PR was more a feeling than my
usual regularly scheduled Friday!

Dave.
