Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74849606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SAEfUE3x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE5DE10E527;
	Thu,  3 Dec 2026 14:49:30 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1852A10E527
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 14:49:24 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4a358881793so7781223f8f.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 06:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796309362; x=1796914162; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jeDPQY4SKKF5inyzFCzjnpykXP3zc9dwP/4D2+XCn/k=;
 b=SAEfUE3xRVbF2JYryTx1lcE44RKBwOzwBTB572RHwRmoWptOc7IG+AdSQjmPuacMBS
 81c8lwnPlbCSu9OORGE/ou3VCW7+pq2XdYXXaXOL2tRSAsod3mK8dftMiXM7eU3zHleQ
 XdyfG87rlP3TYbU+oxF89ji1pQUu586tYHT49mU1CIZNwCMF+0Qy/Oq79uXO8MnyBtnj
 z0JKYH2XeYASusUwwxQ1qZzTUY2ZF21V+07IzMqpsCzFagd89TC4vy3TsyNedfnMYvzl
 JXuok9/JU+0yaxJZvNQ0VYJ2QsKNUXMAl9JS/Us6WLsJFXjRWD52c9AMrH/jjJndm5ws
 hSKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796309362; x=1796914162;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jeDPQY4SKKF5inyzFCzjnpykXP3zc9dwP/4D2+XCn/k=;
 b=jTBJPF6OG9jZOMNRyAwqKSWZ5mHagaQ+XaKackUVY26ZC65aYXppfwuq7CNMTxDSkh
 BebGdB1qHOPUPUJbvHws97dhMqXoW0PDVTbR/BsYDPWYA+q2pnl93869mcj/PnbC9O2x
 rR2CuPcuWnPx8DXnJXlA5NT2GQZLmIZ8b5Gl8MMFU+awEGa4IYpDHPggyurE4GfkDI7q
 lMH6fJyJUkQuhhSSYdsUOSAaX7X/LAWc/1VpS8BPsbQMQ9l/jgLgntqSsrUjThfzqe4L
 AInehiRvaDf6g8k+PxcvTcqth862ynsaQVm2tnXEjyXa1YYpKCbhraRWqRtjI+VCfY3s
 mC4A==
X-Forwarded-Encrypted: i=1;
 AL+hErFjITzp4kMJt5cZuiExzGHBgV7zWG6gvVUdzuyJq/hZ7PeKdgBQSHnAt1qakRdmXNyWPH0saMU9chw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9qC7ekbZrU0ZnHRhME2upqAThOk19++X+GaCtUvQV+IND4Uf5i
 607tNoZexpXIskpaP5WqgIweYW8UM6Fjp7mFASfywuINsMMgnzjuph8=
X-Gm-Gg: AZFdTZdp8HLLxMpkw5gRnOhzLIhS9L/pfKBkD9SRDQl7z/QSFn0s/NOvUrNoRzRoSSn
 ZBcNNnmSMZmZQRm9rv2C6WdS6ZhO+AMjfC1ZQ3O4HsiTejo7Ih5y+i0/q1eO62mK8aBxeLAsVbq
 wvmfDZ4Bk/AhWH8XqjKt9/ndLm8CRLcsUKZBxpDM+zLtIAzvzDrJiLxJGY3M4ppLFLTNcV6wfdu
 x/3wwJE+ZbCHhFzdBifwJQ4e83qm/LTQxjXB2QQxq5MAXL72DZoXNUOBYmDHdMdr+60GAWg6Dmf
 75qePTZ9F4YpFbNistQ3LcIMSblLbfM8p8TbL6bmUQpTe748bGW1OVmwgy953cYg6dUooyzMTTQ
 xKjjaquvraGM5WchvVrmVu9BLLNYbfe0y1csnpuzP4RlCwK4e1F7GD7zy4uRCYBGsqgqH2k0yIg
 pBymP7KsDKGpmGgLXd+Pyl3nXh60976XkFnEKYze1U6MeDU4ZqKFrW8Kyx9NfUnGK9TeUYef9jt
 Ifj7TQUnY5QNsAdscEr3wXlCAK6pXyNBZeWcgwIoRWwHkYSuK+u9nCbcpv5qrsfJqCOqW7RuH2E
 FjrN+h0LoXAnHwP5PwW+9Y3zdveLuvgfjrReCnq3tKL7x5xYv4W0HZzfB3ghxpOnY+YJkz2XQHQ
 Z98WfvuoHoyYzouuMsHu/ArMyaw==
X-Received: by 2002:a05:6000:25ca:b0:48f:bcbf:26fc with SMTP id
 ffacd0b85a97d-4abb831077amr86250543f8f.53.1796309362291; 
 Thu, 03 Dec 2026 06:49:22 -0800 (PST)
Received: from gm-5411.seco.it ([94.32.53.128])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b34e9c3ffesm71927084f8f.19.2026.12.03.06.49.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 06:49:21 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: u.kleine-koenig@baylibre.com
Cc: Laurent.pinchart@ideasonboard.com, airlied@gmail.com, conor+dt@kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 gianfranco.mariotti94@gmail.com, heiko@sntech.de, jernej.skrabec@gmail.com,
 krzk+dt@kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org,
 luca.ceresoli@bootlin.com, lumag@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 neil.armstrong@linaro.org, rfoss@kernel.org, robh@kernel.org,
 simona@ffwll.ch, tzimmermann@suse.de
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge
 driver
Date: Thu,  3 Dec 2026 15:49:09 +0100
Message-Id: <20261203144909.22899-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <axEqRBm9EJc4PtVe@monoceros>
References: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com>
 <20261203013324.30650-3-gianfranco.mariotti94@gmail.com>
 <axEqRBm9EJc4PtVe@monoceros>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Uwe,

On Thu, Dec 03, 2026 at 09:39:42AM +0100, Uwe Kleine-König wrote:
> On Thu, Dec 03, 2026 at 02:33:24AM +0100, Gianfranco Mariotti wrote:
> > +#include <linux/i2c.h>
> > [...]
> > +#include <linux/mod_devicetable.h>
>
> <linux/i2c.h> already provides i2c_device_id and of_device_id and does
> that more effectively than <linux/mod_devicetable.h> which ships all
> *_device_id structs and thus introduces a bunch of unneeded build
> dependencies.
>
> Please drop the latter, also because I work on removing that header.

Thanks for pointing this out, I will drop <linux/mod_devicetable.h> in
v2.

Best regards,
Gianfranco
