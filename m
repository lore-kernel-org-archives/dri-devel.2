Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF812606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXJROfXa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 024E810ECD6;
	Sat,  2 Jan 2027 10:52:32 +0000 (UTC)
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com
 [209.85.208.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 097C710E1B4
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 07:56:44 +0000 (UTC)
Received: by mail-lj1-f176.google.com with SMTP id
 38308e7fff4ca-3be8dc1fb10so55934401fa.2
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 23:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798790202; x=1799395002; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rch7qqqcXdYSMOdKbxiixN9FKxnhMfOzggo+MZUZs9E=;
 b=yXJROfXa0ynWtnZeDu2LOTlBB2d3WKUu3N5b1c7uKmC80utOZMOTX56iOBMWUHhc7V
 yL+s1I/JifZv1FO11Xus7HV71pV8b8/9m6Nb2fyw2YpZr7AH3JVfSn5W58upEWbGuAOq
 /u3CYI5zQUp2OrQTke/01JlR4guCQCS2R9UwjCuyvWrQj5jeM0K2NjX0a+dNv/JwK4TN
 W6HDjUnE2XPgZAW7OGRVngcyyaLbgG7kVzFgEakpAZOn+jHfzIS6aYoWFStZvfe8rJbM
 GCcv30EQVGPsm/H5xSgIvFBqsOyNKUwHyQYb04fBEXLNfrB220+8FX5ymQyrmkLODD3s
 r+mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798790202; x=1799395002;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rch7qqqcXdYSMOdKbxiixN9FKxnhMfOzggo+MZUZs9E=;
 b=Kh2v0rRlTgrQr3PplUsLh1yGbIBAj9KL3txe3TU3ZbSxTW0ZLbEeFloXB6uPtlR2F3
 ZXcRvWN6s/C2O/F9t4SxbakR/zduP8abyvd9GM9/KUmgsa8Y0B1kjZhYO6pSq5VEvt0A
 qyE15oYC+YZtxq3uuHAXvjIZrABDWTeOeHtcFlWV89HXFDkMOeDEVFg6JA7CqQtKO5LM
 xB0geSUZ87va2brja01jlFPH8E6GGWT4K+MlV5w2oMfkXp7TlAnqXVhIe9NxbnjIJxm0
 A0cbG1iTn63y17Lgp2qjD2K1w3gmhPbJMbvM7yA2wDV85jEhzC9MRcJEeayK64ABbyb2
 xtrw==
X-Forwarded-Encrypted: i=1;
 AL+hErEBhmeiCIMEj35m+CoPLAFM4xoTRRCvO+oCRi2kZk0v3DIH+q3xX/0/wWklRcEuuRadvl8eLV5fdUI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGVKOdWl/QKg/RhwKk1itPViTKHL6WlmkqC/D9MY1LkH1DZ77y5
 DSS5OY/BpWmmUFJIFkM82mob3qK3PkC6N51k+Ol1Gmf0KXLf3AINP0hl
X-Gm-Gg: AZFdTZdGl8SdmdM8TtknvXSRGoUnXmDUzm9tBdBXHpvZ5XupTIFHhRp9yqGV+MftZFY
 fZJK/jEh4HgVICxRYFUN0F5O5kgaoJSN98xJMwr+CmPg+er4JFbVGjcAJ9qF+nwUHsuCA7IG94j
 o7COGhk4bQON8Sha2NB0akNwTpgzUhGFiviZhocZRFQX7s5PfAWBR29LVdXf1C9wQyI2g1IOXZV
 tDgonf/bDpA96S+moFNVIXmbqQQFax1GLMqalqIMg1q05mjetg0axYfZHBMRxdGiOU9VebPH4NK
 7rqQz5MMzLNxUVfY97A7KAd8UZG5/JUb367n4t5Gp8Q5lyh7TdeSYprIZzJ6BrxYxvLFTJv1YF0
 RvebG+CTIcsm84zvkU4qcpccKRqJNWAsnMU+tlTiFHE3CL15XY4b0yFuMb6l0P/RQgfBOn6q+ln
 mN85IBlDtBFzcpVEdy3YhO0161o1i7vHsQlRbk7duWEPO9mMhHQSxKGS3WXrATd1mqc2WLJ4LNe
 aHix2pbv753+RnJmBRs/+NysB42QRasOOfezG8FbUWgOYspXMmlJQBepev83EbYkNZnH/bAe7iy
 sOSqgT/okxXAhBaGog3iSYWUmOqXDLsYRaqB3LdcW0pbpcQtA8XN
X-Received: by 2002:a05:651c:1543:b0:3af:9d9a:650d with SMTP id
 38308e7fff4ca-3c2518f65f5mr65981241fa.1.1798790202049; 
 Thu, 31 Dec 2026 23:56:42 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.56.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 23:56:41 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Liu Ying <victor.liu@nxp.com>, Neil Armstrong <neil.armstrong@linaro.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 dri-devel@lists.freedesktop.org
Subject: [PATCH 0/2] drm/bridge: ite-it6263: handle DDC and HPD errors
Date: Fri,  1 Jan 2027 11:45:54 +0400
Message-Id: <20270101074556.154-1-liu1298662399@gmail.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 1 stops EDID collection when an IT6263 DDC transfer fails.
Patch 2 reports unknown connector status when the HPD read fails.

AI helped review and draft the changes. QEMU/KUnit injected I2C errors;
no IT6263 hardware was tested.
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7

