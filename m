Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2F0606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kpKnk0Fv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC3B910EB05;
	Sat,  2 Jan 2027 10:50:19 +0000 (UTC)
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com
 [209.85.208.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FED310E1B4
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 07:56:05 +0000 (UTC)
Received: by mail-lj1-f181.google.com with SMTP id
 38308e7fff4ca-3c9992c6956so37678621fa.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 23:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798790164; x=1799394964; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=o7M3eKjswiieHz188pFiZ4LiTpwWUkgNYXPQNPF0dK4=;
 b=kpKnk0FvKDbCHGjUp7qdOmDxqk0EiSPH8aNVedUfOeQ3/HdB3jT4d+DtuDEmryZimq
 Uo/KZz05VXJL5iLrJaosN+GNEbE6hXxQXTg8jjO4uUvYf82b83IwsP5m6HlmfW0NEpOy
 vAb1++TIucKMIwydnYt4eQnVFFoCaDO4Yu2e83F8qMPKw4XqndL010LDSUgThU0HCnRV
 H1zZAB4gFCqv8/v0Yjr4yX+zA+3DdlaUnOXCbh/m8kRzUN7hPObWgrlMhK8o6v7gG6Fw
 Gl1tV7bYRNeHR6ekKacaTSRf/SjO7aUdSqHGk/moRh26MfuTkh+p0n314ktYHhRoteIz
 U1fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798790164; x=1799394964;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=o7M3eKjswiieHz188pFiZ4LiTpwWUkgNYXPQNPF0dK4=;
 b=n6N2By55UKZRuncw8XWMfnL4mLIasPtTli8cx5T/YJX37SUHl3Qyuko2/WnbXdFjmn
 LOnUFXxbiThLtDU2V4mTrHvOHfFYmlKfkS5SB8spg93/2lTF4vQOtWuaAxObUT8J6o5s
 ftI7YiPv+UsjTc0vdD0RczVZ1b1CtRWzPi94wDIBZ++ReDdgMP5pfwZmxqy4GsP7ApJf
 u+vNvhFwhiKh2mpOcrSu1GQ/cE3svsnq/25KTgtPogl94ahwn/S5CD/+DdTNCE2xVrHT
 MyeTDBHZZk5SfQOgmoOXeu6+kHzskBwTeivsqAMeAUnGFon1MkKjx1nQkHkCuudUmB5t
 yIwA==
X-Forwarded-Encrypted: i=1;
 AL+hErG3+iT25BM11iFBo4JUHwOvFxM7Xt0huy1+vmlp542J1WDJlpX3A3zi5isiH3HkYZJwii1Mx57WXcw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHX0vJP7bkpGUlWZ9wOCdWlGH+pX3m1k3J6XaZp47sG/6Wid9Jb
 M5WfW659KQq6dpHNZedNkTLruf0LMZ4z6oAHMG4xgDz7DredmXNKbocu
X-Gm-Gg: AZFdTZdt1o3w2uetotK3XsTPpec/p7v5ntNMrHKwJjhczzaRTXuOCY+6br+h0n9Up0Y
 8lR5dOSwnknmDfOyEMIGfx+rwwf/hwVR4oNIUyn6r8kTKGkIbQ5QDbudETUsaGR08b/MPD4JhcT
 CSwBTlX/fOu8PIJd6J085O2XAhQ+IN0UR5pBLNdvDOIfLGxCWVADygUOt4IWiMBVLbi4JQI3tNr
 gBoZgDMcXTuQOFSmIRyU7+uYF+Yio9oOeXYcBBEg9mWNOgE8kammS4bUKoZosnyo1lehOclON1m
 zDsW/RnxC2UzrDvE9GAOxx2DncJ4l4THjMcndKDOzqYfbdRwPxRL8tXaUigHgSH9mW3WwijgSIJ
 gUUgFtCKDtaqmGdn1CbIhZ2AZQ4dKCVriiwOW5ENdNdkqlx7r9G9VB2OoPYk1hwD3DiHPQ5yTpP
 t6WhQZDQ5VPP5c73JaQwUpcDTmE/0U+T+NsXSUxfAHYE3Ny9Br4WQzXrf5OBPRWFOrz1AtwFYUf
 Nm00U2skTGHKr2mh9fQPDNblvitJH8cGcFdiFr6l2Z7Lq4Vtwa6tont+XFx5NXJa2OufWkLUxhY
 dgX5z2iY7sgbntJakc4ahIqmPVE7CYSTCq4xMwzwSyAiHbvFD6I=
X-Received: by 2002:a2e:be09:0:b0:3c0:d19e:a12a with SMTP id
 38308e7fff4ca-3c25452558fmr70157801fa.19.1798790163548; 
 Thu, 31 Dec 2026 23:56:03 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.56.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 23:56:03 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>
Cc: Jonathan Hunter <jonathanh@nvidia.com>, dri-devel@lists.freedesktop.org,
 linux-tegra@vger.kernel.org
Subject: [PATCH 0/2] drm/tegra: dpaux: handle probe failures
Date: Fri,  1 Jan 2027 11:45:53 +0400
Message-Id: <20270101074555.132-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:57 +0000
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These patches address two tegra_dpaux_probe() failures. Patch 1 publishes
the DPAUX entry only after AUX bus population succeeds. Patch 2 returns
a runtime-resume error without leaking a PM reference.

AI helped review and draft the changes. QEMU/KUnit checked AUX lookup
visibility and an injected resume failure; no Tegra board or concurrent
probe was tested.
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7

