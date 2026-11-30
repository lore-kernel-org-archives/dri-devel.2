Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AC2606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kvxN0hZQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 661AE10E537;
	Mon, 30 Nov 2026 22:41:43 +0000 (UTC)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com
 [209.85.218.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D3EC10E666
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 22:41:37 +0000 (UTC)
Received: by mail-ej1-f41.google.com with SMTP id
 a640c23a62f3a-c4d581da0aaso1500481866b.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 14:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796078495; x=1796683295;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=GTFK4EzjKWYEKjJ6GJOwt5lXS6uWTAKFL8JfdTypTw0=;
 b=kvxN0hZQAUg75csbSQLAp51051bYiDqMZp8Y/qoN5XY/6Pf+ifsOCWD9lQnmZAaOuY
 IVN/HwvbOR9RO4okpy3jGGHjebpBk35ovk+R60t1VHpMea+9+G53B8kKOsRWmA7HPknp
 JQXXvgGAjVLLsNglaUkvFGuI2CrYvleEU/kEg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796078495; x=1796683295;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GTFK4EzjKWYEKjJ6GJOwt5lXS6uWTAKFL8JfdTypTw0=;
 b=Wgqhsi0liVrJ1SIGdehyW70cZLgXjjzsuidFVb5tS5wiQbjsQt9ZRgIEjyQzqsBFyX
 RnAX6RRtEKckIAU/p98QPEJX/+8ndFW8YVUPZJt7b+ah/qAgj+uyhWNkOpEAP5ZMdCDo
 WBrhNgMG0gba5qWaM1b/aer9+qiIe4JvfR7wGcPU0Zi4ycmGYJkqwCfJegihvO0ntBvv
 vo6F65owwz82B8nVwPw8M/1Ft78xGql/UQ0siOLEf3xjidalHNQ5Ex1Cst7boA92jgbl
 PY9AgRLcCY7Zt+MJqOKQeO5lOsvyU1hmCMKhCXpp6MB176dEwgHuTRd/SvLGrPdo4mpm
 L/8w==
X-Forwarded-Encrypted: i=1;
 AL+hErHQsRpBiSB2g8Im8mWcRZmSx3ovxnwZ55DplVnYOT3MOVDovmt3Ma+wnkYEs4vwKGalahVYqks5bcQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z85bweIy/DR0rzgnXHRf0b3FxSokdMJsxfqcgVwfagPJho0zrx4
 m6rHJI2+PbiD2NsKkePjAOpnFe5Gs/u6RH70dScFY6pYojK+e3J63w8MUr3+nib7sr4dE/+apl/
 /ckdAVKVw
X-Gm-Gg: AZFdTZeu0fx6DL+0g0dG00TphN1/6ixQ6+vhzXmliTSmryISdHpA4r9rAxITF1MiIR+
 sg1Lwv8Nj5FJsky+qJp5UHImu0jz0MF/lY1FFFRepmBKHWwrURLIMK2x+uY6UHPu6rdlWGP6kOy
 x27UKNqIgFi/170ihInuncxmoD0emVYEx1ZpGcFoE6f/leTl+6F6OyXmwCEKePMO/F4jK7gQw53
 fP187nHTXVXS4wmORsdtEh8jUrCogeQKnTrj7frlmLVKNxhjII3bbkEpMGiNDgs5H7ybRrnV/Ve
 kQJ8iJpU0rDDq+5ebqwNS3Il17razRfytNUsgGeFNW1nYSuloX/aG1VudNj9i+p/Ocp2fVgH4UL
 ro1hFJ4EEN0ITSaW5xC2LMQ6K/t3Qnqt+KxwoDLkqxH8/tPGQ07pQ3FxkBY2eSkEk3pKyviYdrv
 qKukNUawEDboH5fLVD9xebKkPb2AwRce4ciMIJePTfR9c5Lc9Pq+AfRLLGDMwbx00my4hGZt7KU
 bm6lMgzK6fH1lBGFIUyMCJbB8lbU5hOyICRnY1ZA5B3DKL90HK2UCJDDlpJjTTU5obIPiQuQ+Zd
 jd6/WBo/JypyxIfWq11GRw331w2g6Dzz1vX0BrLT5Q3ASsLluvVBrqkDA+8Zll1ndcNTMZhUFis
 wbghPKoiJFM3bIA==
X-Received: by 2002:a17:907:3e92:b0:c51:f490:cafe with SMTP id
 a640c23a62f3a-c51f490cc10mr636783866b.11.1796078495467; 
 Mon, 30 Nov 2026 14:41:35 -0800 (PST)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com.
 [209.85.221.42]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513ad026a4sm1215066466b.2.2026.11.30.14.41.33
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 14:41:33 -0800 (PST)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so10561285f8f.3
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 14:41:33 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErGYC5FjsrXwXiY22bKBMYVc3l+HyuBGj+3uUq57uEhRWwOAo9w9tae9vSjsSb2YDQ/xET82uDTlH/0=@lists.freedesktop.org
X-Received: by 2002:a05:6000:2881:b0:4a7:1fca:e52e with SMTP id
 ffacd0b85a97d-4b80908279fmr36271492f8f.50.1796078491718; Mon, 30 Nov 2026
 14:41:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118150045.2414052-1-haoxiang_li2024@163.com>
 <CAD=FV=WQQyw8_bhVi8Y0JbxXB8XP62ivBPUnfrgWGMcLo7qLtQ@mail.gmail.com>
 <DMYIF16G9BI6.22TYKMLFPA3IM@bootlin.com>
In-Reply-To: <DMYIF16G9BI6.22TYKMLFPA3IM@bootlin.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 30 Nov 2026 14:41:20 -0800
X-Gmail-Original-Message-ID: <CAD=FV=Ui6NZ1CU2f-iKJ2UXtEx4h2b_DbQ3fGzyUTaCD=eEVaw@mail.gmail.com>
X-Gm-Features: Aa3M54pUwNe6ACZB3-rExaAc83L19LgeLSHRHBiKdkFb5hFmMVHytbSReaXTCzs
Message-ID: <CAD=FV=Ui6NZ1CU2f-iKJ2UXtEx4h2b_DbQ3fGzyUTaCD=eEVaw@mail.gmail.com>
Subject: Re: [PATCH] drm/bridge: ti-sn65dsi86: Fix DSI host node reference leak
To: Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Haoxiang Li <haoxiang_li2024@163.com>
Cc: andrzej.hajda@intel.com, neil.armstrong@linaro.org, rfoss@kernel.org, 
 Laurent.pinchart@ideasonboard.com, jonas@kwiboo.se, jernej.skrabec@gmail.com, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, 
 airlied@gmail.com, simona@ffwll.ch, sam@ravnborg.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Wed, Nov 18, 2026 at 9:24=E2=80=AFAM Luca Ceresoli <luca.ceresoli@bootli=
n.com> wrote:
>
> On Wed Nov 18, 2026 at 5:42 PM CET, Doug Anderson wrote:
> > Hi,
> >
> > On Wed, Nov 18, 2026 at 7:01=E2=80=AFAM Haoxiang Li <haoxiang_li2024@16=
3.com> wrote:
> >>
> >> ti_sn_bridge_parse_dsi_host() acquires a reference to the remote DSI
> >> host node with of_graph_get_remote_node(). If ti_sn_attach_host()
> >> fails, the probe error path removes the bridge but does not release
> >> this reference.
> >>
> >> Call of_node_put() after removing the bridge in the probe error path.
> >>
> >> Fixes: c3b75d4734cb ("drm/bridge: sn65dsi86: Register and attach our D=
SI device at probe")
> >> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> >> ---
> >>  drivers/gpu/drm/bridge/ti-sn65dsi86.c | 1 +
> >>  1 file changed, 1 insertion(+)
> >
> > Reviewed-by: Douglas Anderson <dianders@chromium.org>
>
> Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> Tested-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
>
> > I'll probably let this sit for a bit and then merge it in a week or
> > two. It doesn't seem urgent, so I'd plan to land it in drm-misc-next
> > instead of -fixes. If anyone else feels like landing it sooner, feel
> > free.
>
> Agreed.
>
> Luca

Pushed to drm-misc-next:

[1/1] drm/bridge: ti-sn65dsi86: Fix DSI host node reference leak
      commit: 5de4885dae61a0e1708402e1fbf8f9d600ef1f4f
