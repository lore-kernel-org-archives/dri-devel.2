Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB83606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=acc5N9Vm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 217E810E93C;
	Tue, 29 Dec 2026 11:11:41 +0000 (UTC)
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com
 [209.85.167.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFECF10E93C
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 11:11:34 +0000 (UTC)
Received: by mail-lf1-f54.google.com with SMTP id
 2adb3069b0e04-5c5ad0c9ce1so4466688e87.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 03:11:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798542693; cv=none;
 d=google.com; s=arc-20260327;
 b=GEwxnZckwfeo7hKyPTtDbfXkspMGRy0bE1R+NQhsEF+nrBMDiqOxrhnDo3BCJjxdzG
 M3c9WIR0/X2bQyvqCKkNiZqye/Vj4u2TLXbkQffGA0AxQhUk8pe9Qff9Kl5BVs3RXJFh
 SyJxN/L0pe30zEE9vcj4OtJAlilm3JhnHTpI44k6cnALvBvDsHbFEhIGWL9Dz80kPope
 9VNVGxAKWMY+swv7rMXPRe5zq1mOEgf8LJcwPbThT5eXGf8z1XJROkqg4FI+1cSs0mQy
 bSdPOEUJuv+t41RfmYY1A0Vv6zCA1MyB+b7VZGdWL2uVuk1QTUhsI3EYtEhlIfux9qEK
 zckw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=hsWQiwTAnc+aMtES17Buw048zd18uvX8QiqSNjNyyAU=;
 fh=bWzrIqHGk28JpB5w/CCkMyEQXUBkJ+vFTNO6iS3ouDM=;
 b=gQt6GdSDtDVFmWEZoY4O8i8LrsOz0YZ3D1xkRXyX7huJh3eRHWwSychFXaTJn6se8B
 EBde3F7dTsT3o+Se1u6RJDsSDl9+ZPdJ57Fqyr4W+rlyN0znZEKsdLXqFP6by/sy2bff
 W9bjF7E2+hEiy+FsSZ5KsxUkrjeA0e70YscgMR4IInxM48DxTrouGrePu0aHWsafEQXy
 0vRmkYtKerJrk6WkdTatLtxUptBFrXI2il1FE2/5aTLtQvh3B55/wZhXDhsvizYQ+KhE
 hP/8C3VjZFVLSbifQlYWYGIR89e9pZGORQovtey4/w7d4MYji+3iBLRyVdk/o3KY5U0n
 hqzw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798542693; x=1799147493; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hsWQiwTAnc+aMtES17Buw048zd18uvX8QiqSNjNyyAU=;
 b=acc5N9Vmf0kBSJKr4cqDgkRkmWxkEle6Y8bMtsyCzfz1N/i17OLhQd7OanWEN4CQga
 dHyyuOyblw0owtIlzJt/r1Q6PpxjJdR30ANbrHzwWDCwzftRlCpUJ6Ns8V2mJTBwK26E
 mm1h35rlZ8VJlV3/sfe7+RtuZiniYNGjOdJXz0NM60jmFdy7+v133qGPlSfd8+fy7oQW
 BL4dGIsmen9VVtJL1cU1wm7SYznCBmx6vHhjX89s6B4oqG+FWsgejRYtl8Y8iiitkGQV
 xas5s0WxwLfCos0TQDTBXQuT06EPiATPD58Wnep5aEgpOahX1+I3ffcthKIVr+KX79UL
 o7lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798542693; x=1799147493;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=hsWQiwTAnc+aMtES17Buw048zd18uvX8QiqSNjNyyAU=;
 b=TOm/iq3pU/04JG5HAH1+UFx9JXYjIEq/0lpwMUkJQtAIKNpxwOMF/BoeXdGPLoDSSn
 rOwhd+qICLhCRrhsR/e0hrQ1UPcWA5Xg2XejpmyCM5p3Njx1cwdomwi+gI99BGeoSXGh
 pe/Wa4LFdwUgcxjCFkgj4mZiBmz9SpFDkJ1LEw0HT1CCDY2Z7nFm/L6vW4GuzNmuN/lz
 UJy2oZL15vqCSLAzXaPAQhRMlgsSmLTDtMVGglfkV9QQ7jsRwsbxY141mGC0GYe4OBNW
 F1nRagQfMpB3BNxZG1UicTr4V1VAPU2wWDkHy/b1TtygdwpFKYv30hndYbv/yzMFaEcQ
 KfJQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH7qWQQgE8g/FvdwcFe1+LEY3kKi+ojoA9b6oeMmH1I8IBkhncdtKKlnZ/Kx59bxgAGzXwRZquTK7o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHx7ZPvt3MxKcphQxLCwfsM6Df9fcEbLeVUPYhjJrKdcKXlJqPH
 Ect3RQiVbkKULDwohU+6WaiYuRdFOfKAvEwKDbL4eQcmDWrQP+GLZAN89NmLk+9ahQBaFmlnvgQ
 Bu1/w4RfZQ0UzzFNrjjOsjAFjuul736c=
X-Gm-Gg: AZFdTZdcI8ySAu+4EKJl0bbV2X8EczqrqhsnrDXgZDzBRvC2FTiRnxJbGJRM68HdC8D
 s7wawXPtE5O5WNWpK2L45vvYGL01LmQjwb8XdgcH50pZUI/E/1sJyfZFAtJjbiDUjpg0NhDDLed
 zN5gtN6/1hkAt7seE+juiaqCSV8ayQi27+avEWulMds1JXoVba79PENlKi9ADI3s2cLdH70HNkX
 e/j5l9TTakIwHgrUwAZWL+IPDIO2xXLmULKrG4B39kkcN7pkxHoR4yzhELKQSLJ1QBYeg7tWENz
 XiuYVwGDGJe9bC2U5qBvdsTTssz78+nY4bUO6DzlgkhtQHxipMQdeUbe67qUw0CyXQgKLPrCTrK
 0yHW4OqS2bzshVESUPAXZ5KmBHCEQOkVLEFDZLAt3wGy39tUlpiQ8/c0cNwGTUuscno759xPGiN
 WXC5O48v6mxzbSYH9ga9RNjEIDUJ6V9hID78numKTG+E2EnHcl7rGyAHMWS4wv9blQSpkihol+0
 1lH2CyMMq9sCQY0YZi4TcQ=
X-Received: by 2002:a05:6512:2356:b0:5c5:c370:a456 with SMTP id
 2adb3069b0e04-5c5c370a4e8mr4367093e87.46.1798542692659; Tue, 29 Dec 2026
 03:11:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229-staging-fbtft-init-sentinel-v1-1-eecafa1a58ab@gmail.com>
 <2026122914-styling-yelp-798d@gregkh>
In-Reply-To: <2026122914-styling-yelp-798d@gregkh>
From: Yash Dodia <yashdodia.work@gmail.com>
Date: Tue, 29 Dec 2026 16:41:21 +0530
X-Gm-Features: Aa3M54oWM1vQaH_IaDkuXWGlf08P4C8MDY5Mv7RKLsOE225pljRPIJKw3AlotWA
Message-ID: <CAMB3tSn5J_7PAS+59S6aJiyb_Tt3FJ9ik4oNGFdTuAT6kGJxTg@mail.gmail.com>
Subject: Re: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
To: Greg KH <gregkh@linuxfoundation.org>
Cc: andy@kernel.org, linux-fbdev@vger.kernel.org, 
 linux-staging@lists.linux.dev, dri-devel@lists.freedesktop.org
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

Hi Andy and Greg,

Thanks for review. I found this while reading the code, there was no
hardware failure. I rechecked the loop. The extra value is read into
val, but it is not used because the loop ends on index check. So this
change is not needed. Please drop the patch. Sorry for the noise.

Thanks,
Yash
