Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF10606A327
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsmHBsAE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 541B4112867;
	Thu, 10 Dec 2026 09:35:44 +0000 (UTC)
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com
 [209.85.167.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E32CC10E8C0
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 21:59:14 +0000 (UTC)
Received: by mail-lf1-f48.google.com with SMTP id
 2adb3069b0e04-5be3cff0f6cso1314337e87.0
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 13:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796853553; x=1797458353; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x1LN5m3bAaFJi4Hf8DDK0BZw1g39l/2G/OFsxa7sk18=;
 b=OsmHBsAEI5GYoA1j8iNCWEdonad3Nw4Veuhkb/AsT3zkGuIuEYoZK8irZC6iA5VuOk
 QP97M3VzTCBE8SnQiiGRqGsDCyXQjgtsCgMPUso4ay6BSfY58LIx+NIwEovsxpIK/0g2
 nheL7v1mv/vbS5wZGVi9wWwgvrwZnJjLPkUN9ZRDAZKArQWSwYz1THF9V8bq0L1rxH5R
 iYgTQFBwQSGbJHQNV3Tt+7wze3lpLSTHOI/6UzDN4TAbUnAgZETSLETWCihB3gy5n3uI
 cXs0gxRYY4Tt+XGEkDFq2J19zr+bxrOrLmxdnIf7yno3yskyX+8e6mxewPsD5NQRAGWv
 xQUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796853553; x=1797458353;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=x1LN5m3bAaFJi4Hf8DDK0BZw1g39l/2G/OFsxa7sk18=;
 b=T/QC2Li35o8D4JcHH1/e/Zg56F0vlk6GKlq5osC3FnTvZbsIXku/0dMpH4hQ2TAmBW
 yi4FypxjqHjLESjZ10ZAm7uGmUmIvgZNQ6opqEgTqGHFvqSJAdY2dHBndx+T7jav6mHg
 0jFvg/Xe9HotiiS2GwEMGs+bmEvx3gn0aljX5Sic+BLAprrurVKgwzGGlZxF7ByYCpxY
 YjoL1AfywfPjp5/lxJlGn/0AyS/pvo00tj8athTRy5QZ+BsY9t4LpN+XafsrepbmrdZE
 bDyLEWFrI8fZX4Bx3DlxYAhgbk4bFj51e+bfCpgxRylYU4hiMVyskMrQRYOCiTJD/ICb
 XmiA==
X-Forwarded-Encrypted: i=1;
 AL+hErHsLLIdRVhgy0Qg8VceKsxyZuENkc3L8BP+kCvXxPueRtpOw8vQkatCP/hCcYEvCGJSZCnJpHGjsv4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFaBYeeoUsfU7oXL1BW1ZML8gIEr8uHbk2RrxGFQ+2q7ToARn8+
 PdXHqdEOeViNHQon+whoYhlmeDL4ddg3N4CklQD1PC5Y3nqrZTHlXwZS
X-Gm-Gg: AZFdTZdm6swmYfclP2F4cJwJP1lJR0nTwPDDU9bC/Pq1oaFx2hu/cioZBdSFQI/pdf0
 jar2H5HFz+inzq+ojl5uWzEhTS+1kIlBFK/VXSVav5aiBc4odiw+edlBSiMMZDNMILwBRi0K+zl
 DpMCfQBIwgSds1Lgy7RYntKxg6KiClqSNQoRwmQSFYfFVH1hBjwTuXsXkSvgN0Vtpd9s5RFMivW
 yycLU1ZBoNePUuHkdxDyPqOhDW14IXZuM+Qkh80bU4pV1UGzzDxVADI5RG2D1xKyHDItHRciugC
 i2umjYo7gZE2itir2BR3gRNTGyymB5wXTuzfgL1NCCHpU7zwJgjApjflz6P2Wh2rDCp5KbhI7wv
 PQ5ms47MWaDV2A+FM/qTBlDglgzTG5khZwwNuj89OjC1AWBOipMugXt651V02+Q6SOjRXccghGB
 osLNRKhd8O+Enalgp/Wd0edc/KQb4dUS07+b0ft6ztKJcB5w2N6NrNYABhyso+kCmWhnW5wrWw4
 qw1tVWpANR4CBRXEUG9dNG1oUO+/t+U0BbTNXOH2QgezpfNCGUDKxlROubvHqX+OiwKDpTcPRf9
 eLsJfGN5rGr3yKs6Iu70DAWp5BSOXPkrzsjuvR4lSdeQbJlkYItGlTB/ps0EZPMkzfiGKPikCer
 gH+qQf9TRVvXNQlsZdmdAnyp+tl9gUpU2vzJ19hKDmmLFWC2ziMXr58BwYp10fbmVXHWbbNnj5Y
 epxvI0hYJhiy2ZdCQ6iGGpXGLiMcCBobMnbREFF1PGyat0vlCnR5hO
X-Received: by 2002:a05:6512:1245:b0:5c3:3b1a:1c9 with SMTP id
 2adb3069b0e04-5c3b4bfbecdmr1108650e87.50.1796853552711; 
 Wed, 09 Dec 2026 13:59:12 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c3b4468ecdsm806815e87.10.2026.12.09.13.59.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 13:59:11 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: Keep compute-cb devices across channel
 removal
Date: Wed,  9 Dec 2026 23:59:07 +0200
Message-ID: <20261209215907.4143158-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209200535.4083406-1-gabin278@gmail.com>
References: <20261201084430.398721-1-shengchao.guo@oss.qualcomm.com>
 <20261209200535.4083406-1-gabin278@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 09:35:43 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:05:35PM +0200, Andrey Derkach wrote:
> I couldn't test your patch, as that tree doesn't
> have the fastrpc_cb_devices_create() rework it is based on.

I have now. I backported it to 7.3.7 together with the rework it needs
("misc: fastrpc: iterate CB nodes manually instead of
of_platform_populate" and "misc: fastrpc: move ADSP duplicate session
creation to the driver"), on top of the v7.4 fixes. Two hunks needed
porting by hand: that tree has no fastrpc_remote_heap_release() yet,
and its probe creates the compute-cb devices before it registers the
device nodes.

With it, the oops from my report is gone: the compute-cb devices
survive the ADSP stop and are reused when the channel comes back. The
same test then ran into a separate bug, an exported dma-buf released
after its fastrpc_user and channel were freed, which I've reported in
Loic's thread [1]. With a local fix for that one as well, two ADSP
restarts with invokes in flight pass, FastCV zero-copy works after
them, and the user-PD leak stays fixed (memory flat over four CDSP
runs).

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712), backport to 7.3.7

[1] https://lore.kernel.org/all/20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com/

Thanks,
Andrey
