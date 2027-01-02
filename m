Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FDD606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXAayhhP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1220910EA78;
	Sat,  2 Jan 2027 10:48:11 +0000 (UTC)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 922CC10E002
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 03:39:29 +0000 (UTC)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8f29820c39fso3038287b3a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 19:39:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798861169; cv=none;
 d=google.com; s=arc-20260327;
 b=gYXLHqVtMX1f3U1UbwSeViXEjvIqqdYHSmezE73F1CaRMvuxs+ETePsZ+Xllh54uiP
 DanVpjD2gTfMYvJHbBbAuZ949mhcbMQS/OofCJN/6n7M/VKH61ol7uyVidiOwqvAsOeS
 0yvV8ydNXj5Cpz1PzGj2ZiohTh9/XJYdjAeePQhO242zONhwos5FrGxEhLz7XWcsdXY/
 npYgSox159x0ZUqQChd8//af4Vtkck1NFcg9hOdx5ZJ/lKm/sUx0mXBbOfN5bba7EU84
 SQ+/euuTUEscqzyGpzRvI30mZYWiYRdDeLtEW5i7/60i8t0KONk1OYZafzVCjatduajL
 +sSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :mime-version:dkim-signature;
 bh=WOGf05Kg3b32Kf6l+2To+tZ8vhgE1hugBXL0v0RXZfQ=;
 fh=HE5XNgBaC+RMKy5dcWvZB6DzUv2joOaY/aaBtaw24W8=;
 b=P6ybY8MRu9DZ7VNsIbS5GC0rh+pbyVWNAydOOdshw125evGBnAlwi0JKymP8GFD4UU
 0J7kzq9rEuQztiTXw/iuq29/abWymRDrP02uErEMTI/dGynYNljMq6uSxmNnrhYbNWUs
 nfc5nAgpVwVmUlyEZUX4sPHBnn6E/wqyPh9jMcgIwqc6ErHpDeIbmybCMGqOrIrCE7nA
 RjUkwkqA8HfCqjidg+qdRUNrrhqUzBTa+JA6nGRCvUm8C1CE9JLGhIRTNApwTcrhOtfb
 hEwXBaA7c3Fu/z2I4dINxKIHn08W9qXJKcZ71fEQj2rcA5fruaBrUf08+YUipNF0EeBJ
 J54Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798861169; x=1799465969; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=WOGf05Kg3b32Kf6l+2To+tZ8vhgE1hugBXL0v0RXZfQ=;
 b=nXAayhhPOdKHFY2sjRoU5zAnMIrOzJ5mabeIN53rPl8cP2G00IKAqTmLjdOTVBcF0c
 4X9EcWmidV+QqhFo79D0IZ/DxBgN+Gq9ltgAExtaH2JUp8eOUViAs+rralBgf43NI26S
 Hiq2k36hiHsJydZ67zY6aOVXmoHAOKugtn5IuG05O0S8UTulR5DQ4dsjLdUtfP10Ta5N
 21o1ekNMztkq9EyHHM6gkqCjpBAcGW3BHN0/zPuFF8hBj3VjkHM4ke6gLZPdWlXTloVT
 TEhQgSlL9V8gexUWnnSEFPjdtovsOix0lDTj5HUtpuU1Z9AE2tLPpmQbn3ta6jMRq8LM
 5S6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798861169; x=1799465969;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WOGf05Kg3b32Kf6l+2To+tZ8vhgE1hugBXL0v0RXZfQ=;
 b=H/bG/tAYAacLcuNTqOSjo8TZRYc8DdjtUFaj9QMHQj0KwGu+GyKGULhh/4TyBJg7hQ
 aXpLd+CG+MrtMkxyp1luUo4LJNuaVXl6QfJ0o5HV5GJcCq69A+ViqaBMZeHXIO/bQ6HV
 G8QwfrPUZGqZG0peiDH92WYRWkG573ToMQhzHf7Zun6bisH8UYtaBwapt6tk4QelH6Gc
 OmB2tCHnc8KdM0j2ZAs8r6LwT9RR/Hv2obA9JoAZbZvj7miHezlvj/9U8u9Q0vwGZDKr
 7g/qvY+VlJuT8iXOlyxCvHeiixKqRzKMqKyAtL/AOVWKGjmhZKOGDmDbKrfht2R32iym
 +hMg==
X-Forwarded-Encrypted: i=1;
 AL+hErECJNgl/2HQuAYvbUG2XssGRYPsoLnWXN01ENRPIykOAeAJSP9fl5n2p1fnaUw0REW74fzSou58VUY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE5CCbKbZKDPl8dCI839xcH8tTKZhadEkmAcaRPYuooiAOHAKS3
 3IlaalQm1gscxqWTc85llVv+xHoGqIkmy3zJ1eCpWbvTNgfoaX5z9FWJPK6cQ3/TbBxiBaAMfP3
 TCtx1YERXZuNzw4Eegd9fmeYQbm9aOmg=
X-Gm-Gg: AZFdTZeonNvAiPqjOHRoi13IizQj9PO8FNzApZK5XY7EujLM063tKDa4DTH+NR83F4M
 xtaDimtBnOKOxB3kg/qPZsdHKDu2uu//sOMGZEHDHBqOPNlMeY1TLHNPFzdUXv9/FjKVGMjiGMd
 FKgzGUgS+I2MWB0H56q/b9XI6RxZseUT7n2z19fqYZcWOsVMSQpQvZNGo6O/DU6kfM9hMnZ1qrG
 D/qjI6UwjtT2hzRUGGPZliJZheN0x49sRiKSXylgA508fGV2rK7qcb32Ho4SIsfhmpyc1sOcr48
 d4ZpdQ91qe3YX/t6UxCPB2Fg6NVo9z7dKeo9iXCRO9DuKMQXUllnx8hxVcF4l/ebnIpvQZReW+Z
 FqwvAQlnxyUGsKxjmZuwe9y9SOiFQjfRpZTcny9nEaheGhpfi+uTocT4PgrhI
X-Received: by 2002:a17:90b:4b12:b0:3bc:a87b:2db with SMTP id
 98e67ed59e1d1-3bca87b03ddmr10903580a91.58.1798861169026; Fri, 01 Jan 2027
 19:39:29 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 2 Jan 2027 03:39:28 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Edward Jessen <edward.jessen@gmail.com>
Date: Sat, 2 Jan 2027 03:39:28 +0000
X-Gm-Features: Aa3M54oPwAWbIKp_5i01IlQPMji8SL5Z1GrIoi4aAnrLORi6g0PS3WYrGaAthDo
Message-ID: <CAHh78mjoh1cf+Wv0S1ZFhCRZd4e2fHO768zxbARET3bPDbeNkQ@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] drm/msm/a5xx: Use the downstream GPU idle timeout
 on A508, A509 and A512
To: alexeymin@minlexx.ru, fabricioakio@gmail.com, robin.clark@oss.qualcomm.com,
 sean@poorly.run, konradybcio@kernel.org, akhilpo@oss.qualcomm.com, 
 lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com, 
 marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 sajattack@postmarketos.org, dmitry.baryshkov@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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

Hi Alexey,

No need to hold up Fabricio's patch on account of PR #292 =E2=80=94 I've dr=
opped
that 250 ms change. It was an early 7.3.6 bring-up tweak before our
Mesa/UCHE fixes landed, and I don't have an isolated 7.4 regression
against 80 ms. I'll re-test 80 ms live on payton and follow up only if
something concrete reproduces.

Best,
Edward
