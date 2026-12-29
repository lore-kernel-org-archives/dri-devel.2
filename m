Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB3E606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 00:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZTbMQj4J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28B6910EF32;
	Tue, 29 Dec 2026 00:34:46 +0000 (UTC)
Received: from mail-ot1-f99.google.com (mail-ot1-f99.google.com
 [209.85.210.99])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03F2610E462
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 00:34:39 +0000 (UTC)
Received: by mail-ot1-f99.google.com with SMTP id
 46e09a7af769-8665dbe1d36so3743150a34.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 16:34:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798504479; x=1799109279;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:dkim-signature
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uObl1jeKKc3b6W5tDZlNoX8WqPPXMEFj/amk6QaFDrE=;
 b=SqynNdD/L2ujhd9NdHKldO9mInc8w0qmD/ij+JmErsKP33BcKETBRwVge7LWBrFUFQ
 jJWLy86ZnMWfuTh1fNjg6sTxM8O6n4wq8pLss1DRD2XKfJR+T5D8yrRB+2/UGhY4XCup
 sSL/chh2Q7ZG4yMnf0/hCDkWNskj9fY3kRfIm9AAOPon0hO0IlgkGrbBAj9xoOffcFQr
 qEpWXR2rJB6NuVoM2RRAI9GOwr885FJU8cNaLfWJCnFc/mbb+Boh2oojhCjf7w/lbHZL
 ZsZtq6+twcKo3zB/9h1CpivT2kmk1WMfj5DPJ9NGvSL1xIX0TzSDpNBBTw+ziIlTYjP5
 of7g==
X-Forwarded-Encrypted: i=1;
 AL+hErGINsiHEWJFl0j5wyFbl3iSKvazMDA44/cyY/IttIaVffYKAmDPsM4UIELvlupHgnwTdiNUMf+MwIE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHham/dPt/lm2APPBsS4eh+Z18Gy3zogwMENffpHSmDxtRPiAUI
 sH0w1KDYjxI4p7V3log3fmKFo9Kto/n9rPNzeho6kpVfyWMz4wrtqV+kmdC4M3MaMVAknBq7YPW
 ZKYiEdoOIFekR2CUYTjJVT8Ck+9b1LNa87/bqmxEo1QKNJm2R5dRzyqYdzgSvgX8CRbzZUJyBGA
 +DAMe1GiLKOhfVp/DmdQ4kfUf5ofHTTuq+zou/rDJzQWB0EXv/1fSjW09L9NiEdnop7rSTPk0s7
 ZfLZrM5b1i0taDWpMI0YbW606pK
X-Gm-Gg: AZFdTZcFLxr8qCJl1AXcYobISKUeu9OeFCfY0B8WrNpzLILjxUAEYXHS7KQuZpObJS4
 jsctqA+z0YyptHau9rupTtvHKx37hzqudGixN0R69Uz3aKUzo6M69+vDGbiSAjvM9MoI8jq1sG6
 V7gV0KLMwNJih1BWzBl1AfsKQT4iEz7QfkI8B1nDYB8fbR5Tij414ru43bUWgPDKZ5gCRjt+O7g
 YBt63kgb7g6gIUK8ankTa/7mi/V/5kDK5YpTMODJFnaygkZ/I+dbzwfYwjCgT3Php+eQL2RMSVq
 BnbUBY9WzxRed7aPa77CjtexSDms6hTRKGEKvctzRgovFFVI05ILIirg7F8HHSBpE1TpEzm3+zV
 flhqh2YkHIg8pwVarBBNrmQ8OgFRffqE1hbjDIkcOY3ie0pCGoQsV2+jYD0Xf2xr377OoIxFRbN
 6U9Q/Zo0lbJQNTzKTw4vNiIXzN/wwT/MF8Sz0qst64RaZEj1qp
X-Received: by 2002:a05:6830:25c4:b0:862:a48e:24c5 with SMTP id
 46e09a7af769-86683fd95a4mr18348715a34.7.1798504479014; 
 Mon, 28 Dec 2026 16:34:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 46e09a7af769-8664d1bfea6sm1077453a34.12.2026.12.28.16.34.38
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Mon, 28 Dec 2026 16:34:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9247a9ee905so95690276d6.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 16:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=broadcom.com; s=google; t=1798504478; x=1799109278;
 darn=lists.freedesktop.org; 
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=uObl1jeKKc3b6W5tDZlNoX8WqPPXMEFj/amk6QaFDrE=;
 b=ZTbMQj4J9aZ8S/7yONx5/lgYmZ/voJBgbp7NBgcEzv94hAEDQ5QPvUfBWthTZHaKVx
 CPHny7psxiq+UmE3AX9bBGIX5SFrP+IH2CubCLmtS+E27d8dJOykAp6eWeef5yeXXFMD
 08Hf5INAm2tcxwz95JY8PiC6jORau+jY0AB40=
X-Forwarded-Encrypted: i=1;
 AL+hErGhnMqSIbUIAV7geF2DgN1CaPhO+0gZjR9c7HtX1+xIbaWiV2mnD1Tspq0QlYSXtqICOqh/bi91wJc=@lists.freedesktop.org
X-Received: by 2002:ad4:5763:0:b0:91e:b505:c2b7 with SMTP id
 6a1803df08f44-9249fd1fc29mr413066136d6.53.1798504478262; 
 Mon, 28 Dec 2026 16:34:38 -0800 (PST)
X-Received: by 2002:ad4:5763:0:b0:91e:b505:c2b7 with SMTP id
 6a1803df08f44-9249fd1fc29mr413065826d6.53.1798504477876; 
 Mon, 28 Dec 2026 16:34:37 -0800 (PST)
Received: from localhost ([192.19.50.250]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9249e3907aesm183526976d6.45.2026.12.28.16.34.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 16:34:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 28 Dec 2026 16:37:05 -0800
Message-Id: <DNWSOIRE35HJ.10YLITR5UP30A@broadcom.com>
Cc: <bcm-kernel-feedback-list@broadcom.com>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/2] drm/vmwgfx: Fix disabling several legacy display
 units at once
From: "Maaz Mombasawala <maaz.mombasawala@broadcom.com>"
 <maaz.mombasawala@broadcom.com>
To: "Zack Rusin" <zack.rusin@broadcom.com>, <dri-devel@lists.freedesktop.org>
X-Mailer: aerc 0.17.0
References: <20261228224846.1197321-1-zack.rusin@broadcom.com>
In-Reply-To: <20261228224846.1197321-1-zack.rusin@broadcom.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LGTM for the series.

Reviewed-by: Maaz Mombasawala <maaz.mombasawala@broadcom.com>

--=20
Maaz Mombasawala <maaz.mombasawala@broadcom.com>=20

