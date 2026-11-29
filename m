Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C743F606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psPT++Py
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C28B110F18A;
	Mon, 30 Nov 2026 15:15:25 +0000 (UTC)
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com
 [209.85.161.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42CC410E1DB
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 06:39:51 +0000 (UTC)
Received: by mail-oo1-f50.google.com with SMTP id
 006d021491bc7-71b45386310so4495717eaf.3
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 22:39:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795934390; cv=none;
 d=google.com; s=arc-20260327;
 b=KLgvghrHDkKCgOnLggW38mgO1KdKMxvx+A6PssoUZ3H23PqD2IOUCB5iSxgOIi8y/W
 JSo5NyNTtfmuCyBudJ6gE45J4tJAel4TYEJfmg94iU+42+ZRZZbWvxGaKnu+XCk/U6B6
 7xRvSnGroo2AJqoEc43VVR7tUAuX3TfeLHfQ5blcsLL34JETq1axlkEXIBoD5iYzqb8Q
 IHkazt45JFmqb/i9ggMe2dP0Z5gxy1Wx1nIRUvhHg97n9wtKOrKkgE5ZrLXb6kQm6TyG
 x3wzoeaQn112G64uS/+xfL1hTelk4q8B+S4Z3FMBS5uGhTfIVNjOV1J4+r9G6MMJwM0k
 TCLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=wPPlATwLj9qFxxPTr2592Ij1tryUz3gNfSOejGTb1j0=;
 fh=+Y0RN/IGXQAWUizeZRRg7CzrGljrYgHj3aYjQ93eLBg=;
 b=mTUevD2N7CoPPdvvSa4LYiuhqOBWtjZvpi5mDJc0vnl145CgNdzBKwqvkKMBMoj8f7
 vDbGcXb+R6YLdWzlY02ca3B1YWMPI+PNywCIzAs1d56dywoThmQQZBqnuu7LYOAXiCzm
 YtI6boBPdtdkTfZN6DB04k3QBgXKW12F7mjL9M1dBktuKKKF9nRWq1dTeIYeEkS88bVQ
 iA4L+Axixi/ea9rgwB1EmQtzGV5GfJQqDZhbBZnDR803m2Z0reIHtORWteinSY02KJZs
 YT/VIOEt0gM+f+qe0e5BbSmQKZOtmex2ZfquDmXC/069J1GFLz2jJh5neD69Q8WXPjiH
 G9Vg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795934390; x=1796539190; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wPPlATwLj9qFxxPTr2592Ij1tryUz3gNfSOejGTb1j0=;
 b=psPT++PyZk/795RD9iOJ92a/7fE/mzYMxnRhkK26l+xh/BaVipkpNW3NBD97UK30rs
 Rn9Ss+Ue3yijgExn1ADu37/npeD9eNZaDwOC5jpsq1kQf+erJqG6MRiQZYjtC7UWUcS9
 EuB0PuzXTYjgZd0ZMlS5qrWl/tkJ4E4itpFW4gikGe63zCwXGMhK1pgLc5wOsouPtYzc
 XDeBRHQZ4NgLDrwgSfCcBNbz2rdtodgIxulRvAiW/EETZ/1WFoMI/zf9FGavlazytGOY
 jC5woRF779Pwk/ZG9tAE01UAZpXTi2/RU23fkK/eDWqhtpxF8MHou/nnPiqpSmpJT9Wv
 OfUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795934390; x=1796539190;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wPPlATwLj9qFxxPTr2592Ij1tryUz3gNfSOejGTb1j0=;
 b=WHM2NPKmXgHPw+M9BxJqLEj6ocFs8m2BqNvSsFHWRJUedR5WYkaTFnypToNpyBQHIr
 UE/232DBhr9AIGPwyLnjTq6t6JNSSudS0k/LW/sdSsqNvl5HFktryuA7GWGhz04u6KSa
 +IHESK+fPZgchaYMvqm+AHczhK/CDEZaZ5laD0aZiUKQLFoRVMsGoljXzs7L2kppdA4c
 lTBfz0XNtSU6HAUE6Pe96g71tO2pac1vDAhZnbecGqO3rqEwdlxSGHzOl4U2akfnkRPn
 Byktt4wz/QRUszgazQDp1XIcfBD7PhkhvN2TZgtQZ109+HkzGuR0rDjX+xC/6hagYOcq
 utVQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEaMNZxmhU3bldiiiJPX6rPYvDn0bABrWnIiiRpFwjKxMF0C9i28FxBRfyviG49gsFL72rgr24ovf0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9H4R2CXizh29CjabMs9mX+aWyq265vbL5bwXTjUxg2hpfCpKPH
 XhMgQcdfRdtjFgpsaml18Rc+ou6AR3vLVxQJSKfZ73gkfObGz5c22ZGDI0R6by4xl8ojfrZLcXs
 Y4ZxL5HDD0yJlS3oRk1paTo9wfsGxOx4=
X-Gm-Gg: AZFdTZf2yHe8Z4cw+s2mbuHFgMbtIfOCNJGORQOUVwjH5CwedFHo+u7AuKV+TaIi6Qg
 uy26o9UkHXw5b1NqL0EuPO2oKtvy6qC4kNoNcHP2ezqcBdxhNziOJ1rFCJKL8nXjomHlF/IoFR4
 TDjQlyfOXKa6SvJBouEwfTVz7EyOpBNhywQ/FxvvsPzp0YuQNPj3ssIGQENpGTovPdOt0WgQsEx
 LtTnvpQ+dWB+duI4RaDosoRAqJ60LSwv02Js37Md8tinDYG2EWUuQsFrug6L8zDfWTnyuxajHNS
 uTdFAJPOIyJOE/U2nrFSxCsrLB+LZXaM5pkfl0MXDU2mY65lL5LXab+uGVzvEPH+PZUrisRzXvL
 SSlB0T8gAKgcRA0dqAGohD450UkL1C9QtcETQ5g==
X-Received: by 2002:a05:6820:4185:b0:71a:fb4b:a990 with SMTP id
 006d021491bc7-71b395919c2mr21462582eaf.79.1795934390314; Sat, 28 Nov 2026
 22:39:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261111163819.143147-1-himanshu.bakshi478@gmail.com>
In-Reply-To: <20261111163819.143147-1-himanshu.bakshi478@gmail.com>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Sun, 29 Nov 2026 12:09:38 +0530
X-Gm-Features: Aa3M54o0rRDRrWx3AHDaizIOfyHKpiD1YFZ-gvG2siEhrcSibJ4QQj74iUNWGEo
Message-ID: <CAGLmz9+PdyZbZ4u5UJ+n19nwoYKR4gOgVYMoogZ7CdmNG-=M2Q@mail.gmail.com>
Subject: Re: [PATCH v4] staging: fbtft: remove unused fbtft_init_dbg()
To: gregkh@linuxfoundation.org
Cc: andy@kernel.org, error27@gmail.com, cenzhang@linux.microsoft.com, 
 dennylin0707@gmail.com, dri-devel@lists.freedesktop.org, 
 linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Andy Shevchenko <andriy.shevchenko@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 11, 2026 at 10:09=E2=80=AFPM himanshu bakshi
<himanshu.bakshi478@gmail.com> wrote:
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Reviewed-by: Dan Carpenter <error27@gmail.com>
> Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>

Hi Andy and Greg,

Just a gentle ping on this patch, It received Reviewed-by tags from
Andy Shevchenko, Dan Carpenter and Hungyu Lin about 18 days ago, and I
wanted to check if anything else is needed from my side before it can
applied.

Thanks and Regards,
Himanshu Bakshi
