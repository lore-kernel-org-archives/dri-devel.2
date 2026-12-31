Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE69606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 23:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Hxh8IJZ8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4604610E60B;
	Thu, 31 Dec 2026 23:40:41 +0000 (UTC)
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com
 [209.85.218.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E5A5610E60B
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 23:40:35 +0000 (UTC)
Received: by mail-ej1-f47.google.com with SMTP id
 a640c23a62f3a-c521de65d01so1120131966b.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 15:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux-foundation.org; s=google; t=1798760434; x=1799365234;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=X/WflY1ThvngDBPKvHJ14qnYGo1eEGVs6dAB4747IzI=;
 b=Hxh8IJZ8uH3PtD6VvVUIlY1NtmP1xn2PGJYb8cF+8AjYnNygor67y7v7VxEFMiwcuR
 kXpQXMg2V6ayqy+vyIRM2jGUKIEeEo0kegOJUNl3weHQjaK/ZNTIrQQ3FKyWo4PZ8N2H
 id1miYECNmo2crZ0+MFA+zdJz3HEkn1RffinE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798760434; x=1799365234;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=X/WflY1ThvngDBPKvHJ14qnYGo1eEGVs6dAB4747IzI=;
 b=X0zFsC8IgEfmjPfpgQjjPRmhtt+1g2JGhgCAm2qOcE4zYq2h60CRJPUCu81Z9jBXIS
 BLeZeUg8RsvCBkkPOAkh7QpYXTcAXFRSNaGtkDymsQJ86MtvK14aJsxjTJAHTQnDVdF5
 Oy4CDhjYHvHXUkEsD4+rVwhDlqdQJC4MCUyM8npoB4Z1R+XabTJCmiFga0XNHBhX/knK
 sMnvvnU5iFQ4er3WzqZ4lnF+RXVMMgpsNnB2qzDnQeWa3LeV/udoTE7UNyFvPo1ma4jv
 Hnae8wbVBPwPapen6a0R8r+tyTR0uOeXIUcxlHeUUwSas+apQofR4rbtmIbG3UalkoXX
 9BrQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEX8mOf7RrF0WPErCmEFCF0vaFLkuhM6Y8j303vhC8qx+9AHbLudKhJA6SKHIvi/F3jTJkvL+Bs0Q0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE+Z79Mlp0yJpUYPdobdSRFJdQTpTwoYizCJSl9yecgZGNXeBdV
 4Z0eVSi/a7lHogE5isof5NHbsMT4QpLQeJjIP8IqZBhFjXG8N+mZL532JLh/FQK8gZV/r2F79Qc
 qciL39H0=
X-Gm-Gg: AZFdTZfoG1sQWz9LOv06FKq5WEg61qTr8Yt2pemleEoHfuwJbsjdOF+0GKaXrqh6wNX
 9EiG+9WD3jQOMXV+1DSvfSIrsHjwIE+kU0NWsDxKFl5Ehox0mc8p6/hhjxLnv1JYEsqjoVh8UKt
 dSShhMlwP5g8EqpjV/s8xGM8iH9Lq5eiQ4XXExchTnqyp5AidZGxiP64J6LAMG+vkEbb6JSYosr
 zRQ/hrnLAjcJhQRnu/CY3bGkNekUyvMiKancMB9buVdXuABWWtezlURD3161067GO+rCh76exzn
 2J+zQrAlfqQc4vxcrz0mR6ZImcPuKE4h9eYMsU+23yZAesUCJVSDDTwBDSzKHSKkrsuo3L051in
 MnguIj07vHVOJsh+tw2yS/ClLOt7DS+lN/g5Pw0ufjRKhoRyStxa8GXVNkkFzWDot6z9d7LSXne
 jU6RqjdnDfn5lShhrJHBfqJUTfv/Jgp0ygpqOi4sBaawknHiCKVLsom3Qfy1wr3lnccwMY2Kp2K
 xHRAkvErch4DFDRA6yK8qIJcGJ5oC0PCuqpLz6cE4Ct1y1lmkxOcLHQEdeR24r27SBordxEP4jW
 Qh+zvbE7n6ChIN6qwhAK559Y+MaXibbZwChDpGyDbcLSzn8I+Rq0wiuDgDfnJOg4ret66SAo3vK
 mWxL6HzVDqax6MAL7P3ALFDhy
X-Received: by 2002:a17:907:96aa:b0:c55:8c17:377c with SMTP id
 a640c23a62f3a-c59ea5fea03mr1868928066b.4.1798760434142; 
 Thu, 31 Dec 2026 15:40:34 -0800 (PST)
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com.
 [209.85.218.46]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f33a0sm1122853966b.39.2026.12.31.15.40.33
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 31 Dec 2026 15:40:34 -0800 (PST)
Received: by mail-ej1-f46.google.com with SMTP id
 a640c23a62f3a-c5a84b9acfaso354119666b.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 15:40:33 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErGeUM4TD6C7i0OzsIbT23ujsv3p8D5go+MfA5t1xkjRrVaL2S2AJqNIVp5E4vvfyhPPD2P/BKQoZUo=@lists.freedesktop.org
X-Received: by 2002:a17:907:d40e:b0:c46:7645:861 with SMTP id
 a640c23a62f3a-c59ea5ff553mr1794367166b.7.1798760433302; Thu, 31 Dec 2026
 15:40:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAPM=9tyRpr=T7hbpmSwK_6xF3TmPoP1Do2jddb7pp4=rRTxdtQ@mail.gmail.com>
In-Reply-To: <CAPM=9tyRpr=T7hbpmSwK_6xF3TmPoP1Do2jddb7pp4=rRTxdtQ@mail.gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Thu, 31 Dec 2026 15:40:15 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjcGi4jkxY-SULHnBCLOH3ZJaATnwJ53VuwVPzqys1iAg@mail.gmail.com>
X-Gm-Features: Aa3M54q40KtVMvmsm9oN5zZyotnwLPIpKC1S1-ySgiUBnjladiW5BzJgXw-Tz_M
Message-ID: <CAHk-=wjcGi4jkxY-SULHnBCLOH3ZJaATnwJ53VuwVPzqys1iAg@mail.gmail.com>
Subject: Re: [git pull] drm next fixes for 7.5-rc1
To: Dave Airlie <airlied@gmail.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 31 Dec 2026 at 14:47, Dave Airlie <airlied@gmail.com> wrote:
>
> This is the I've no idea what day it is pull request for whatever
> was sitting in the queue.

Should I be worried?

But it's pulled and pushed out.

              Linus
