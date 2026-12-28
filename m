Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B29606A682
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 19:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GbzO3tSJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4691810E51F;
	Mon, 28 Dec 2026 19:31:28 +0000 (UTC)
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com
 [209.85.128.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B77910E51F
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 19:31:22 +0000 (UTC)
Received: by mail-yw1-f175.google.com with SMTP id
 00721157ae682-8b7d5547177so45985987b3.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:31:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798486281; cv=none;
 d=google.com; s=arc-20260327;
 b=C/XDO89NbqHcbNZc0iYHBfnaejr4CM/g5AqlG5KxDbR7/lZxrT9gVYOH/cTlGQXjbt
 UHBuPrPS4sDJTZWuipl8fCkCjJAnnWSsLsXkG1H9b/MxVRgI2RMEs71XePlFRIox1U/E
 z3sJQ+Vf04mCdRrW2IouBjjW5t0UA4OJIJNJ90VAeiGWtrGG+uGuvaMrxRJRLfRObS23
 ocvxRghw8nxdliP4f/5d0YwVutTYXjTAlMCHDwIEhfoZFWCYCgJ0LvT6yE6G+BsDh2a1
 vli3RpATEoMQfFZpE2MtY42LUVDeZRDzSEFOCkH+mvfdTVWtVkiMh6DoTGSxAMD1ua+w
 mAwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
 fh=0pouqlhC0CUug1f2ZjIB9Ki1TSfy2vRGEM+sJ7Kz1NI=;
 b=CUYkIIBcS/QegjM4yITOhrTefXtsJ5ytZKVZYbtvNNEcSoWUdutLeHaVN6fKZupxqt
 H4QKzhV7c+Kh4+tErZ6YpVHp5kiSVj4TO5Z75A9eh93yxZR8QXphUbvUFlfR4oa1adYc
 uGqVRu8IN64adZLTJbFsZKo3nfowUfeHeiItMwa1BhgMkWhgHK4HAx+2HjED2jfqZr18
 50SFHdZBIfa9fzEaEdEk28f5zzTO9IcXFVgLC1/udihDWqk2QekgyLa+AgcXdP3/XyiT
 fPx0r3mz3F1AkxfKUXsiCj6/AUpbm6xCAoVvnPKtB8dVCSgTf9kIKD3QJRRt2gXV2Fy4
 zFEQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798486281; x=1799091081;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
 b=GbzO3tSJ5OAmcSzrdoPjn9JI0RRAoKobc/LzGwoeHK+W8T2VIMr2QmNp1l7qUkuVEJ
 dqNVE1ljNa1w9PHRaCuyjZBVUXSbhngLRWtXnP+jH8cMh3hvT2RbArUWG6K0QgKHirX9
 EWssc8aSOCoFrkfA7h2USi0XOWABG03vDy26wFtMSBoa4kE7oIWvWtiZbtExVc0cIQO1
 1r86M+5j5YTLKmf3U5nVPqhjOcWuo1pOQbTBrQxi9ii6DBIcMTNE/JL6BmVgJ46SU+NZ
 rOPD1cz/bVXaBmcG7RStEI5b6koljuMGI3UvXkkzdVuOcEHwTZyKPlWTO0062BmQ+dd0
 gDQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798486281; x=1799091081;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
 b=gdb0HPtTNpk4Q0WysGoTmixK8mr8vk5q9na2USQYpzetZjqO0nV6iZEWCTFl7q+gyW
 xHFcr6XX5zLKaxRTDZB4J6cXkWvqDyUiL1dOfer0yRIGSXUq/hKIywiJwX2i5MQk94BQ
 /SpyjfPvKpYn+rIm6H9Pc0HuKXkOJpiXiMjaGDkoVRoZrW44vgqaK4fBsbpXbvzzbrOt
 qvg4lKb9KcQ03XaLwrdI5lNpb1ptePwWgnmX4t+k8KM25h9N/z+vemPS/c7y59V9kAhV
 Lwfb+oWVYXcYEENg+zEkIgvpwwreHVjDHBTAAbtavjdw7gwoigck69sGVnzgHDxA+P/E
 UroQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFrMEsc+UE34CkVCfHKIfaW1FGkScaxfiw07G9cuT5PIkNqZ94ec99adEU38oF0lbgLHlPolFIoP/U=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEDZuutY48OgNa5wtbq4Tlf+Ks6ZC6JiVi7l+YnaoLjQb3FLH10
 9FflFGCGN974wjAm7j7SMQVIrLYxJuDxImuPphDGVze+nbXPq7WTCcAJf4MQfKTbQBn8lVfETc1
 1jkSImg/FeN/bsPc0YOXx3fcHxGdOw4NB0yPDXPhPdw==
X-Gm-Gg: AZFdTZdDmEB2ByBNKtI4xD0nYQ/SM47IUpj33sN9qMLN6yy6sL2jQOzOEKnp1FLaHDP
 xYQnfknhkbUpKDV+3BbuMjNfISQQTEMRAG6lRzu17eYU3PIisA7fqRqHHcdRmW+ej94psQ49IDo
 3simjMv8NbC+y5zbC1iG+BxPg2MdXzQRZOkl4x4nAdIu65Js5B15AxWw/l0ZqD6Rh+Xu5E5WBJU
 WALOmNNJH59meujPapExPfL2efjCbdENiMXpu4RrBs+LJ/1KmfKYwQfo/nKjtnw/CZBXYFt22bq
 h/HgfokvvDPcOSNqO+MgdpYhHdVnDzUb8fejeMBbLJ7h0cnDYeDIfTmfm+067zET7piGRZgrDx9
 A4HEhDU374KUSxRXZQsx5UaCPEbCSvhKx/VlsanJrEmyXX7dFF29tMdpNtkb88XU4q7Mp2CMulU
 ZYnIKbYD38Re2P5Ok=
X-Received: by 2002:a05:690c:7108:b0:8b9:4c25:4ebd with SMTP id
 00721157ae682-8b94c255108mr22776627b3.20.1798486281266; Mon, 28 Dec 2026
 11:31:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797916149.git.gahing@gahingwoo.com>
 <8e9eb05a52abc8a64ed5becdcb634273ef7d3e40.1797916149.git.gahing@gahingwoo.com>
In-Reply-To: <8e9eb05a52abc8a64ed5becdcb634273ef7d3e40.1797916149.git.gahing@gahingwoo.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 28 Dec 2026 15:30:44 -0400
X-Gm-Features: Aa3M54oNv7HKafsVPKXrIbUIzG5mN3-xk4-Ny4D6d5E8O8yXUOxtsf8pVD3pjfU
Message-ID: <CAPGwodp8xgVNJ4CpCMYE2eVLLXzshSpb1Sww_3-qs3r77wEvXw@mail.gmail.com>
Subject: Re: [PATCH v19 7/7] arm64: dts: rockchip: enable the NPU on
 rk3576-rock-4d
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
 robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
 zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
 ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
 sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
 shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
 alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
 jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 at 01:31, Jiaxing Hu <gahing@gahingwoo.com> wrote:
>
> Enable both NPU cores and their IOMMUs, and make vdd_npu_s0 the supply
> of the NPU power domain.
>
> npu-supply is set because the binding requires it; no driver uses it
> yet.

If you submit a v20 for other reasons: This would be clearer if you
were to state that its use is for future voltage scaling
functionality. Otherwise it raises the question of "is the binding
wrong then?".

In any case:

Reviewed-by: Daniel Drake <ddrake@baylibre.com>
