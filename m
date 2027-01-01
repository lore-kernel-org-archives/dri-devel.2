Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B511A606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDp/X+lK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0960B10E405;
	Fri,  1 Jan 2027 20:26:21 +0000 (UTC)
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com
 [209.85.160.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3489910E405
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 20:26:14 +0000 (UTC)
Received: by mail-qt1-f180.google.com with SMTP id
 d75a77b69052e-5607be82928so149559331cf.1
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 12:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798835173; x=1799439973; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SzXNFF9k1RXrVtGi2bZaV5WUDIsIQxciiH+ibOkZTHg=;
 b=WDp/X+lKRdRcgKNRgAo0L69OZmB3+3yIlFFXJNM+VYGMIG7c8PdsmWuP++1x8k6yeG
 839u9w/c6nnX/vBBP4YqTSBOgLTT3hlKWM8HbNn7qSFlRRiMBJcxjjZgnYNU4rs9NXbE
 jq5e4D9IZa+fJikHbfiMaCzyp9Q8DgOL9MD/qTT4XmdLNsEg1PvKi7Fmi894eTup7TjU
 kcfF9pb94QUd3lTJaRXo0KX6UEeB8+KKUJNSitlqCc4NtVJp83q7bBqPVqHoQSJCD/Ya
 5JrLYcudvOyuleQ5pEg2toG0dMvbbJkHYqndiYXy+FtMsDYjEeckHiMZfG2+zEg+8Vm5
 Zrgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798835173; x=1799439973;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SzXNFF9k1RXrVtGi2bZaV5WUDIsIQxciiH+ibOkZTHg=;
 b=IQGisNvayONmkVa8DYUrF+jDM8czrT4eQsEiJedTEeZdtlwnFP+f03730JsAxXvKpm
 yyOHhsZ5s/8/G6Hwlz3iU/rUQNw6JuEr40CjmBrSXGzGrrY3B6GsJUNQP0ff+WuD3CkX
 DGIDrvbg6UFK5zhZMX6dmBmYjJ1CFBWTB/m3uuPqFAaJg3pS6CA8UiOXRINU9hO5j+pT
 ICX+DWiJVprIQVXYNxdTB0Va9LDsp7dfKoUYwwpTCPokLnPqiYaYpHqw4EL4IRybmNX1
 2Q4CPl+bA26VSQ4+uIHd3hw2M0xSgOr+9g2IAloiUkmbXxSLo5M28Xsi82DIrtKaQ9Ya
 m4Ow==
X-Forwarded-Encrypted: i=1;
 AL+hErH6ItcrnSrSxhfD5lgPYgApgRF4cvi0fsDy1FXFU2pieDJcHBeTDiDFG9+2A3j48YKTJa3fewz9ah4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH05SpKq6KZHGbqRh8Umg9am0h9qzFiJLThs4Dgsz1hGHmoDLtY
 BuAMSr7XMfCdop4Q7kA03/cYylj+YBamAfqZvBqn4o0qDcOy/lEL2D/S
X-Gm-Gg: AZFdTZeU8l+hyV8/+7/XJYDoZoMZWyqz3WNuqil32v3u04wlfbh6MSq106v7NKE3cYS
 pP2hR1m0M6D5idAkZOofdF6pVPhobna9X+7qhkQSUZ9v2vpBRoO2gOq+bqzJ9Qnnt7YM2Jfhwa/
 E0A4TCbKX9A8ctiyXLAXi6kAQfhibFtkZezyAEuPEAy7nUe0/JdAwOpC5Rcklx3bKCKJJ3PCBRj
 zhiAeiQYKI4bmGMwJG7XIfx4qElEfkmLdbhaSO6SW6DKacYsTOI65sM3dOyIrxFSZVzIvXnAmMZ
 YUmdZcxuwYy/AuiKiWvy7uUR3/d3Jt/Kf7oNF/+1pmWi54jalebDLVZMQ08sFj6oLjJhhJ4cWel
 3etHN8de1R6+8Njk9ITCWZSFOc3YUQDYkZldjqKS4FWc83lY9wFUzpQqDUM+5KoZEatMpOEMQYX
 fepVnnc+Zv4fVZG5NnbLvCtE8NlUkVBJ4Ehf3dzCuwyfkQT9hVnWXLnWd+YD5jTBuT/cPSDJZWp
 ESBnauktxhCwPEcMElCKcpYByLqfPb9pE30JAHndmD3CjBFVVMjBlDt/0RPmlSQ3fboqucTaNuS
 5UizBLIMiu6N3tyzZJ6/lXgWGTXPzCJqqpOVYphurfbpPENo+mM5neWEdmXxuYlUvLs+a0ndHc8
 a2HmbfAyKKG2UWJjSzP950Z9UP+vamn+oLD0/tT5prxKJXAQoYpx5NU3K0XcNMY4qMVYgC0zBlf
 HJ0Jjq0h2xEbC1r93exRj8XFgeqiwzM2NmFjTux4xbR52oQpc+6UGZ4B4WJ+Oph+ZacjgFXxtS1
 nFO2Ur8dPYY6C51xj2sR85AJ5YV08fjdJ0soRhF2TkSf6uZD3eoDf8umm2IsXzD/YE=
X-Received: by 2002:ac8:5f95:0:b0:560:1f68:e3e9 with SMTP id
 d75a77b69052e-5608f4d822fmr613291051cf.39.1798835173108; 
 Fri, 01 Jan 2027 12:26:13 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net
 ([2600:4041:5051:1300:1176:ae85:f1cc:87a1])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-560971e9d30sm236474411cf.16.2027.01.01.12.26.11
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 01 Jan 2027 12:26:12 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 13/15] drm/msm/dp: enable DSC for MST streams
Date: Fri,  1 Jan 2027 15:26:10 -0500
Message-ID: <20270101202610.29834-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231-dp-dsc-v2-on-mst-v10-v3-13-3fb43c2cd6d8@oss.qualcomm.com>
References: <20261231-dp-dsc-v2-on-mst-v10-v3-13-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Balaji,

On Thu, 31 Dec 2026 00:03:49 +0530, Balaji Kalkonda wrote:
> +	mst_mode = msm_dp_mst_get_mode(msm_dp_display, drm_encoder, state);

Thanks for working on this. I tried the series on an ASUS Zenbook A16
(Glymur) and it doesn't boot: this call also runs for the eDP panel,
where msm_dp_mst is NULL.

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000580
  pc : msm_dp_mst_get_mode+0x48/0x178 [msm]
  Call trace:
   msm_dp_mst_get_mode+0x48/0x178 [msm] (P)
   msm_dp_display_set_mode_helper+0x164/0x370 [msm]
   msm_dp_display_atomic_pre_enable+0x38/0x140 [msm]
   msm_edp_bridge_atomic_pre_enable+0x64/0xc0 [msm]

Returning NULL from msm_dp_mst_get_mode() when msm_dp_mst is NULL fixes
it here. This was v3 ported to next-20261211 on top of MST v10.

Happy to test a v4 on this laptop.

Thanks,
Jesse
