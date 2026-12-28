Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB36606A697
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnzujX5o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 900EA10E401;
	Mon, 28 Dec 2026 11:10:16 +0000 (UTC)
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com
 [209.85.208.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E54F410EDD0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:10:10 +0000 (UTC)
Received: by mail-lj1-f177.google.com with SMTP id
 38308e7fff4ca-3c9992c6956so8869621fa.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 03:10:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798456208; cv=none;
 d=google.com; s=arc-20260327;
 b=i8nCChganfo6Kt5Us8JUAqH0dW6atbeR24Yn6rw783/4Z1SJYSlGKyzY18SiW293Yd
 Mzs1M1NRS0+Gi8kUAY26TURRd0NvkwHJrV55yexPu7OhQQ6+G8JJdrBwYhh855nIeCQI
 OeyTcVlZ3Qg1tXBs+sRjA8Zh+N8ey3YRxckQIMffuogBeNLeBoOHeXaZMuvHiVW1dNYT
 duo212I5sYHV3tY37BJceZ7IFfvqQaUHaw/0KYooSTLKb6js3eaJSiH7wjTf5PumgtOx
 4j1nF5XBucbJXTnjliKnseG+Vp10b7fq5qNqUjHR0nH1DCRuW9u0JaRJZJCYKGqFmjX2
 iPbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=k1E8CazlzOFkxT0EPw9LVepmF5jqN4g8AKKQugvv6fo=;
 fh=KyCVLtIy3Ld2My9YQqyicegVFjxVtPRkrYEk8ArxJ2Y=;
 b=SOzvCmqDjqzDeMhM3+FnaQIZoS1ydDp5guf1to0Uc3wtuucO4u4evL9cYv+bMKJXIB
 QcSyBWv6S+wp5QKc8X1pgRkIERqtHmwJSD/tKj+JeYmZgChVelCvOcX8a7ntR7MheoKz
 i8rQNPYCVDf5mgWQxuNl63jJqUcyUo1Xa91cKFKZABA6EVUh2X2q7aX2Kpn7/vZs7Ni2
 8xGCoZqPXxMQMhMJUKQ18FEIcaJGrauG62G/Kcqt+YBmAKnQMbcfh4lIn8lL/rnYZndj
 fq9ewZ6nJ6EVYhVyvk6oXQ5UajRMU4KJgegFiQRcPeVaVAdKVUnmagq8vNBp93G1q0M8
 afcA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798456208; x=1799061008; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=k1E8CazlzOFkxT0EPw9LVepmF5jqN4g8AKKQugvv6fo=;
 b=EnzujX5oRUC2+sNyNVc+zIpp8ncS2JnrDtN8FDil5BE5X3sF9p20nxv5mZ8cqYHNfZ
 zGd9yRlYchEll3l/BQK3gstJSRaEZRKgFkcuAThJXY9OhLQD8NL++GuXGLqkRN/7HsDO
 Clyifqt4bXdvs2G+4khPgFkO3AKwTuZ7e4bPZAbg76bHg83QXW7EMdBn1Cb4PPcunJQh
 VhEbQfnvFzJCqtg8FMwVjQDaRz9uCDbNDtTem3Dr07FGclx72h6tccocYtj2Pxik3+26
 LlnCwjzHWWqmJepsVrc4B7JcoeoiwMKn4rrztVxPWcpGaqAygMDMFrdamnRig20E9lBs
 8IYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798456208; x=1799061008;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=k1E8CazlzOFkxT0EPw9LVepmF5jqN4g8AKKQugvv6fo=;
 b=vB4dQqAsimWHL0G3e8poY177wS25JTWEQAo42CDRzSkDROS8k6dH6jo8/xSj9YQWkA
 6og0/E3V8v4GEdfJRDYTH7m6NQzF3vD30viwTPCLefVRLh8SqAkxc5dLgRJvO8rWi50S
 nibesZdBhBccL9UmCadewIO7XtqmEpmF8DpLyi9lMRNKsj6n8d2d1YFrjE0cjZp+OOT1
 V/xItyGXYJ74a+NOJ4zoPVQyeJF6eIgd721iKi5OBTf2vrPys0WzbvusMAO7suDzjZCT
 hue+mqPib0FgCkLQNqkwoKaCd5O71qSVIzKAHbIn4bbX5KNYphXo0VMid/yq/irj7ftx
 BoIA==
X-Forwarded-Encrypted: i=1;
 AL+hErHJBWf9oZFgOE6s4E3xXPCY4AbWe3YIL2ZhKEtq/RDEk+7rIHPqIFZrZ1gU6I9bPasyU1UU+7gCQtc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHJncQABROdzxhlbOz2b7DIbuNG2bZxFkcxuHK73Kr6pnigqGdG
 ZHglrwki2Mm9gfRMAC69LBqS+xommGQAwW/HXedwxUG1iFCiTl9Y05VHhkuyBcx0MXkt12bbyoM
 KlywIbp0UEhHTWl1E3Prw3niKaVCg4os=
X-Gm-Gg: AZFdTZcQRep38L7QfgMgiSrm9cQrEg8Gw1ptzN6k4fC7s4NBfQFOM2HkhSb8ZhiEpEJ
 MFalnc31+eHs730gCPz23AQpxKs2hDt7JQezsO3eRZtK++N6gsvzW698Y5dNq0dDUq5in0KbDqV
 qJq8uUqvLmDf79IX2bTSuO1D1mfoGgyRO2eIpwEXNGr1LUHot2dkzMVf6IW4uopflDF5vaLFMEL
 daL5Phq/3jjO2zIeQZ34Iky4ZmSZdKzsqeNMu497Oe3S8UI6DcUOiIf3u6yZZ1lFw4Ji++Rdh9w
 9pA2clu5hRH7jYP59CyCF4S/Qoe+pxzXrM5UdTyYv3JHH7A1rNpU3t9HfpWGm1w5GC6tXznn7/x
 qIooEoSPRFirrVpaRvIacH12OQSGDnjDO9kEhOE/eoz7Fbr4BenJIqaJnq91uforKNm+ZL+xKAF
 GdC4YnDGPG5YEfC/WPDD9NzXa0L0yWFzemjo1YhM71bvakR0sU1ubC7RDVPzL4xFUCzYg0+Qi+D
 TJBMuBkypBmV4tYnXDC
X-Received: by 2002:a05:6512:251e:b0:5c5:c293:931b with SMTP id
 2adb3069b0e04-5c5c2939486mr3803458e87.51.1798456208249; Mon, 28 Dec 2026
 03:10:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAMB3tSm_CWkPYEh143Nd0KvVSw=TjYCGSOwib6-YNp84b-VdDw@mail.gmail.com>
 <CAHp75Vfs=mJyT1cfUChafhupogcsGDxMt6+=U-a1MwWO4OFU=A@mail.gmail.com>
In-Reply-To: <CAHp75Vfs=mJyT1cfUChafhupogcsGDxMt6+=U-a1MwWO4OFU=A@mail.gmail.com>
From: Yash Dodia <yashdodia.work@gmail.com>
Date: Mon, 28 Dec 2026 16:39:56 +0530
X-Gm-Features: Aa3M54ptEBwMLxrXvnKgskW66m2-_w770yu608un_ZU5lXZmBkD2SnHWlm1i_TU
Message-ID: <CAMB3tSmidmoHUT5es3Bu3og7sY05b2ewU01Q9BU90B6Uzg7ZZg@mail.gmail.com>
Subject: Re: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, linux-staging@lists.linux.dev,
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andy,

Sorry about that. The first mail was rejected by the staging and fbdev
lists because it had HTML in it. I sent the same patch again in plain
text so the lists would take it. There is no code change in the
resend. I should have written this clearly in the resend mail.

Thanks,
Yash
