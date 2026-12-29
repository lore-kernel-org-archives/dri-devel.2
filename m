Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB39C606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVw5ULJk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0771C10F62A;
	Tue, 29 Dec 2026 16:42:14 +0000 (UTC)
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com
 [209.85.161.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A93A10F62A
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:42:07 +0000 (UTC)
Received: by mail-oo1-f53.google.com with SMTP id
 006d021491bc7-7215fde316dso3460762eaf.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798562527; x=1799167327; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BxeffaiwwcFR7ZfK/6xPW4Q+3CvJ8NvBX2He5XsxDrY=;
 b=zVw5ULJkAPrEdZq1oUXCOfrbvX/dnzN2uNfp8Qz5ajfTIVkSFhszAKzY7r++zl/zsc
 Krozc9iBxM86vEY4XfzxSDT2p5eU7pMB7P0ekzMJi1jN/jvgg18ApoeFQwTiH1IbUmAc
 3iLUWcoHFen510r789C9ZW4juh/+ZeVVgr5YCHM7TyH+VhbWiL0FvkwCjy3DQiS7J6VG
 KM7gU7+VLFP3HSMWrfUfGSQqhHRwtzJGfHU1NgPH6tU65naEcaBfY2R20zKC4jbEEK9x
 SKzin0FofYw9kuF8aoY5f6CEp6SWYCRY7Wb7AG/EDfF0S0IKP/6PH8+sGQTAKKZ/X41s
 U6bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798562527; x=1799167327;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BxeffaiwwcFR7ZfK/6xPW4Q+3CvJ8NvBX2He5XsxDrY=;
 b=ZGjp0cSvQMwSlQxhsQr7f9eBHr+cO9Br/ocpM00VFCUjaV5iabBRnBy1FEb/tTtV4I
 4rhV+a16kX03gFHeb0bTD9L+J6a0WZfk7hwfXpQjMQtw+tr4W5XJWIRS6ghvTpzWqwn4
 38YHnFlGu0VEgPwYXF57voPNbOPWWyMaQrqEJUI0JEyFiz2oEN80oKhzNVjSj3UDi4Lc
 5ezz2GPuOoHng7eOGU8I0sXPsfgyytkXZZoI2jxtPei5FDOuGvykdMFvIZTEEmhT44E6
 Rzaj4sN4PhdD4fzbB4V7dx06k9TAy+q7EasXaYLYAdCF06v3B9D/eGw4XHC1kzJUxkHi
 yxVA==
X-Forwarded-Encrypted: i=1;
 AL+hErFASOk/zzR/4+nxx/KGPGO5ETrDW9RrOh4wBwNIAtnQjlu+y2e2aTuDKN5qlXJUnYBwWO31oTidGIM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHMfonY0LC4jTwfsJNmADXqaXE21u8fqHWANcDHLeGN/UaKoBQ6
 wHjONvIkow0CtpnDf2hPTVeoGZgohs54AjYVAoTUxRaWTyYzBNzdi+Bt
X-Gm-Gg: AZFdTZdzczeWnmYBYR0d5KXw42R8axXVcXfXuGeKp6ckz4R7QdPrPtPnTjodLw8houa
 1B/qmI1ohACCvy/swpDmp4LZk4UrFcDeevA85TIqhE2v9RMU1izlzJyfO9jMUNLBmGXk+MuphF1
 dVqaf/wcURO6ssQ7uliiRI4AHXXEX8NPhuAZP5PIFy4UOe0IDYjIT0xfRTnwPt52eroy/vBRZ6f
 aCWxkhdno8feH1RJSZMV7Z1eAX2uU9rz01J857LQ0v6/zSlHUUtw9/M9IO5JhxRi/uFA/K7gvYn
 PXRTACewHMx49f2kWBCSZ/qMj4vF+l3Ov52qcMvjvjqKC6G2Yi6ynpUN9hRecmCfbvfQ6rl4+pU
 fdchlq0GtgFz7ZBWq/Y57AYj+Oz6MQOLKoFrRpYPoEtdwOlRaDcVE58FB1TRUiFGSkk0ncEOIMw
 AIiafddHr4NF4wpRsnUihUrZpDJsmZEUpKgE/WNs4NLsjVDOrbyYX8IhD7jRJnHSZncg5RpNdWO
 29RVAyDqRwbUddM3w/lWYDLvj9n3fZCzSvPJYoubAY0EaQPdOE7KSaVNS7zwR6CmxXhYU5di2Yh
 NU77sKKeKwSchdUXvjbIp54CtpJu5dslEhFqmU+YpTERGBZAKm1VF/1Yu93r7i+EWU0tvAzEUd1
 0VGGXlE3GRrJMADzEE7ooL7iPv1tK3KSisZzXrUjiwf9F3MLie7JZmqTIR+NmEl1+C517
X-Received: by 2002:a05:6820:1891:b0:72f:a9e0:bbd0 with SMTP id
 006d021491bc7-73ac695fcc5mr19246027eaf.48.1798562526652; 
 Tue, 29 Dec 2026 08:42:06 -0800 (PST)
Received: from localhost.localdomain (c-69-141-67-19.hsd1.nj.comcast.net.
 [69.141.67.19]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-528f7acbbb8sm9056835fac.1.2026.12.29.08.42.04
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 29 Dec 2026 08:42:06 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: ssaha2000@gmail.com
Cc: louis.chauvet@bootlin.com, dri-devel@lists.freedesktop.org,
 oaroraetimis@gmail.com, hamohammed.sa@gmail.com, simona@ffwll.ch,
 melissa.srw@gmail.com, corbet@lwn.net, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, tipreaditya@gmail.com
Subject: Re: [PATCH v3] drm/vkms: Keep composition enabled for concurrent users
Date: Tue, 29 Dec 2026 11:42:02 -0500
Message-ID: <20261229164202.56328-1-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <cf707888-8379-4302-ad37-db8fcf4530ed@gmail.com>
References: <cf707888-8379-4302-ad37-db8fcf4530ed@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sidharth,

Thanks again for retesting v3.

I've posted v4, which addresses the issue Sashiko reported
with vblank acquisition when the CRTC is disabled.

If you have time, I'd appreciate another round of testing.

v4: https://lore.kernel.org/r/20261229163921.55589-1-tipreaditya@gmail.com/

Thanks,
Aditya
