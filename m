Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD55606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8uvER8l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6767910EA1E;
	Mon, 14 Dec 2026 17:23:48 +0000 (UTC)
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com
 [209.85.222.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7FCD810E165
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 03:46:58 +0000 (UTC)
Received: by mail-qk1-f175.google.com with SMTP id
 af79cd13be357-94b0803169eso122187285a.3
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 19:46:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797220017; cv=none;
 d=google.com; s=arc-20260327;
 b=J1vKn2wTXoUwCveU/xEDcC6OMtp7dNUDcDwML/yttysiHRNMOecLyh5u4Ae0eAUaF8
 HMhd5Jgi/tB1iRAU66SKj4007eGb+jSS8xjAE2Rt2IDOzQ47DEKkXFdDxAG26P19/Cvq
 7h/xPqcZhUcNNJ6oQP95BX7wrNeFJaMYpRrd2P7rs0xsz2GYRwKcY3AUQXLItGZvTaVP
 CaX39NEDGCiVTm2ac2ckU00ZH8foOXgUBvniVsiwFaIxSnRFrkl/opZgctc9k+RAc7dD
 PgAkNCB1G1lbmtVov5Seu53NY9LqEpPKsx6kpjyE13NW90O0AJJ+utNh0C5VPf+UpeOT
 qvsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=L6+mw0gufv701vsL+xDqvdftg1Y2p9oMZcOY7mMRfOE=;
 fh=sHmNZUH/X/mRwGpCCxOfLF45b6HDmwoUTza1kHRXqeg=;
 b=RANfvZJy2QBv96tWF8llNI6bz0MslGD+jZSA3SyNO0jyu2D/BRRF6ebSrtbhesqfei
 2S3sZRQWLYx9E1SjjQVx1OI/GEMvZb4MOsgPCRxt+DocG8q/EI4YSthak5AsUGYV+EBy
 e7RWXFCquLak0iswQfxPGS8RIQ9RYm3JMd1J6bqnekCF76FjBxQtjrrQsT6TarT3VA4Y
 5g6UB75jMNFdgDhoi0W+eUd3yTl30nLDLcL9CBrqqCz7w3sh76e8XgThRTtk0rUkGSj9
 P7mpE0oXHGJUm2MeY5PcF73OkH4QWXFzBynW6nEK2+bwnGHD6zev7SyiU20mI8/WkFNZ
 rhYQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797220017; x=1797824817; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=L6+mw0gufv701vsL+xDqvdftg1Y2p9oMZcOY7mMRfOE=;
 b=G8uvER8l5qUobJ1VAwEy2+lBktfOqXNKfWPa8da16C0W4FLA2cfvF9rnH+w/DDQ7gQ
 wPUNe0VOBclgA3BKVIH3bJxX5UrVNLXrhXIhk5HnhhpkXMTBrMz3Kqpg25LRPuNgID4z
 cWMkdMvDkA0O/CycIeGI4CHV4OMWJdex5UdSeWsxUIi4lF+F6CzJTTJd11NRKyXJXHhi
 w24ox+kbbJgCUs53aTHf0hNI5l1GjB1u2Vx2ZveTGy1QNTlSeL+piV0Z9CdyYyn6oplO
 bJPF/SSL5dx4SersK/5xcB4jHr57AmLVlPnGPUYeJgxv0PH882xUoOkLK2qdoLAajFNV
 bfJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797220017; x=1797824817;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=L6+mw0gufv701vsL+xDqvdftg1Y2p9oMZcOY7mMRfOE=;
 b=2Xp5RVs4V5hoM4VPVTx1cMKbtjrgPqTgxZb2zsG8UTKn9ywzF4nSfEmq+W3Kxreb0U
 5UqaZ6tga3P+HQ25NJq+ja1KGkiEFhltCb6QiK9496CxdT7QJ6hSw7ORkkbynRGJl7tM
 43wG+O7RXNiD+s2e7lyNhLUshFU7wVJYeKp5Qw2WfpjFNggLMI1vW/QtBI1te5cxDYi4
 V9lMbM2qQ19iFSe/eFDlVAI3sROLyUUXvSaIpBMNwdBZxylvNWp/5rryELeiH/j4gUmA
 cAdmq8t12p/8u8EHfbwQywrvG7k4+F6uN4F2N3gUHKxDrMB+IGPgHNFTGMTmn4+FgC1Q
 Z7Ag==
X-Forwarded-Encrypted: i=1;
 AL+hErG+U6jy9nSp/YD3RGEb6M9g0pRkjYquTJILhgBh7xk4wG1dVShEA3isHxwpbjDrndCWWdTRfJdVsYM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/XrrM5Wo/OGQ5qg2Y3ACdq91h/iE+8gKQRrzxUkP0jxYKtSLdy
 giiJUZiJ9fSJ3WWJXt+/2SffnR4gLhQd2zCEwZ2wj29LSjcUvT32ROq75B8YRNlY9EzB0qU79Qm
 q8Z+9mPLKJsN7tYnA7jvNi5xdjJGOJao=
X-Gm-Gg: AZFdTZf4d2ubS/XysGnCkSiOK97qIWAG5Gbrbo4/tvXh8LA3f/eNM6oa90DFzmICUsn
 8OwDilnYoa7SqyK+lMzW+LfGElZQvV7xR2FgSq9qumAH7bl3U47Z9ZKvk9cLf0q4xKs6O3bINCJ
 kasqAVVdKAeA//pp35tPacNlLALAxm+NUrkZvKJOzzbW5aYyYwTHZi9frxfaBjnWE6888I0AE7f
 s61cRaDNcZ1BsA9KuzkKsr64Ur08h9LsYNdNQ+pGaNo9iKZytqWVk24qr17j71zhCF1R+UDwJl0
 tRjf6YazDy9dVUQ221vFQ8HaO26WVw3Y++F6oPzIXlJ0ONmGVkje0h8QTzrNOX0t6Hj8sb8Qlur
 Uv+sODWAxKO+Zyn+/Zv5rn+SUrVu1IE0g1mRxhTZz2SV5m/DTzHvf0SdPwp4zhNk4vUzQOVheTv
 Y=
X-Received: by 2002:a05:620a:7081:b0:94c:985f:d64b with SMTP id
 af79cd13be357-94c985fe92cmr185677385a.62.1797220017351; Sun, 13 Dec 2026
 19:46:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213-drm-msm-dsi-phy-s2idle-iface-clk-v1-1-b5069d3abf52@gmail.com>
 <9C524CA4-FE97-46C7-B497-52C16317A028@gmail.com>
In-Reply-To: <9C524CA4-FE97-46C7-B497-52C16317A028@gmail.com>
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Date: Mon, 14 Dec 2026 04:46:46 +0100
X-Gm-Features: Aa3M54pfE8PpCQufWfq4_IPd0EhnPf3sKZjRZ0k4XstceRlGkGjtDHIYyhnu4i8
Message-ID: <CALemegGHab37HuaOQbYy20j-7KQfYt4KYx54FpNCmo-fmJa37w@mail.gmail.com>
Subject: Re: [PATCH] drm/msm/dsi/phy: Unprepare iface clock across system
 suspend
To: Adam Azuddin <azuddinadam@gmail.com>
Cc: Lorenzo Golluscio via B4 Relay
 <devnull+gollusciolorenzo.gmail.com@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Konrad Dybcio <konradybcio@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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

Thanks, Adam. I tested 5d803e181196 on the OnePlus Pad 3 with my patch
removed. The DSI AHB clock and bi_tcxo were both unprepared during all
three s2idle cycles, and the display resumed normally after both
longer cycles. I=E2=80=99m withdrawing my patch.
