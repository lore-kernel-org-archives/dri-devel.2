Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94525606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=Er/zJxfC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01E8910E86C;
	Fri,  4 Dec 2026 14:36:29 +0000 (UTC)
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com
 [209.85.160.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F23D10E89E
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 14:36:23 +0000 (UTC)
Received: by mail-oa1-f49.google.com with SMTP id
 586e51a60fabf-4932b13c4ccso579592fac.3
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 06:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1796394982; x=1796999782; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VXTopgTfhIEY9hNJBJ16wTyMxunoHmb4z98ux6/hX2E=;
 b=Er/zJxfC8GHXK0Kd1Uh8PgMbTyjBKvrAitn5zLvXB7nhP4F+7JnhiPQsWeFXQ1BNT4
 s+/g84/mHD5/O3bJnFzyGFJe/iKP+hoAwv6H+R/L9e72xhBioSbAUpkGyBIKWfjUDLeD
 jRAx42qJjQIS3Ifohx6VP0MlfAGk1l5JgV5CA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394982; x=1796999782;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VXTopgTfhIEY9hNJBJ16wTyMxunoHmb4z98ux6/hX2E=;
 b=edenYqpUTFXGajDCFxoshSKp6lA/4pAZK5bEa3zG2t1vb5ly4JBdcF6PFwOComCeS8
 sacfQLtVHrKJHy/RnJlYHXi8cCUgx3hODsyXrRhfqqWrCc6RMh3O1Slp2U3SACPl9A8B
 NO3O6s7j5vrSrKaUTx5PKmr36mH2lOsR1Gg6N6XQWMwA82DMh7aATB8/QekKW0GlVapk
 EVbiJKQxQEWcXJydyOi3OX0WGjbMFRVIuPH07CCbCLxTFJPtCqrIco2z8vx64iBz2CtF
 4ZPjQjMh0flsUhM7DvSIZZ1KdYizdG7I/7IGDr3c14CWElmMVug5TOEDgVT/5MxXwhHo
 mI9w==
X-Forwarded-Encrypted: i=1;
 AL+hErFP+XM1wIoiqfbDjS05pXmXHxVUL1SvhcogFLqhlAqw313Hc9LyicJtKo0SgLpHkLwvgsquGC0g2k8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8YOlEf7+PrnCldOp9zLhHAtcnJlGyjgKG/DeA1mivUdZ+lBHHl
 14zbZrEaJh5f+jRQe3nWy1PsW1RxdFhoqPO7V1r4zTylX2DZMSrV2q32XS9t3xWHWIo=
X-Gm-Gg: AZFdTZcJKc7XAgFbzHQVybPIXVsQvg3exZHxlnkVRKgNCor423hkc46Ssc+xQtI7YmM
 JzMpwyb5dkfx6QfRSnyiBE7IkjyEzii+rbrzWZ1nnWU0Ah/xrF5eLvmt6gTBE9Wv+sNyhHI0zqr
 ygIAqd98ulZRo+oLsOcG2OEJMWPla6rDmjjBq6mT2S9DQy+SHOlVimYu4NvzM5nHqF2PfFRapyh
 FWzXG4BOKIwSIdtbz4booecrsRk+lcGsE3KPPozo5a2/ifTeleIBVraF9AXBRUaORiu7x8NTOkw
 Q4ibV89JVblQ/fMZK5QXnRz1HFXx8JYzC+Mzl28zrfFFLJ7JkmqNPN0aoJq2qX0KIZ6zGg5wS0r
 V8SG16uGnuvahsYGONN24VKZyq4thj46Paz64lZ6fSxtndFaxoVQedkYcpy46KQGadco1d0l3+d
 wx5E6rw7cUdgw3O+Ibuey3CYsQrxZHtzBWyRY8h1k/wnbvS39uBDB2X5qJTkG6tBVeVKhcy3ioe
 DrdA+oltAcCgb3oZTKh2sJLTTa/agDJGOXMDkU7sGYG1F6CgzfjkQK32fm5ywCu3A8IOf1wchHw
 x8s3VNLyNNAm4Qxwsv9BJV74x7/VRIp+QTZ18oBEmvCnpXjri6x7fNiNZ/pJaqyfK2dckx10ZzF
 yWc+mlnshZjFh
X-Received: by 2002:a05:6820:5711:10b0:71b:cfa4:c1c0 with SMTP id
 006d021491bc7-71bf208a789mr1314021eaf.46.1796394982139; 
 Fri, 04 Dec 2026 06:36:22 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef14b2b4sm2708684eaf.13.2026.12.04.06.36.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:36:21 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org,
 robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org,
 zhangqing@rock-chips.com, ddrake@baylibre.com, royalnet026@gmail.com,
 ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com,
 sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com,
 shawn.lin@rock-chips.com, finley.xiao@rock-chips.com,
 diederik@cknow-tech.com, alchark@flipper.net, leonard@lausen.nl,
 vlwwwwww@gmail.com, jeff.hugo@oss.qualcomm.com,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 iommu@lists.linux.dev, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v18 0/8] accel/rocket: RK3576 NPU (RKNN) enablement
Date: Fri,  4 Dec 2026 23:35:36 +0900
Message-ID: <20261204143550.252679-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795478392.git.gahing@gahingwoo.com>
References: <cover.1795478392.git.gahing@gahingwoo.com>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 01:01:35PM +1300, Jiaxing Hu wrote:
> Sidong, could you test this again on the RK3588? The reset and recovery
> path after a job timeout matters most, since the deassert order has
> changed.

I tested the accel/rocket patches again on a ROCK 5B+ (RK3588). Recovery
from 474 forced job timeouts, 381 of them with 6 concurrent clients,
MobileNet inference, runtime PM cycling, core unbind/rebind and
GET_PARAM (returns 1) all pass, with no warnings.

For patches 4-6:

Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Thanks,
Sidong
