Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F8D3606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 12:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdMS8suc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8CAAB10FA4F;
	Tue,  8 Dec 2026 12:43:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF31E10FA4A
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 12:43:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E613443238;
 Tue,  8 Dec 2026 12:43:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6B501F00936;
 Tue,  8 Dec 2026 12:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796733811;
 bh=se/OvXPeEOmKKbSZwTP77l9U8PDcn0CBq48y+wt5L2s=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=JdMS8suc1O/UhFSzv4pl6bUPNuf78lKWpGHYPeb2Npr5MORdcMAgvIL0yVKispyib
 3se0y2i8nuZK8OvFW/KR26UMreHmR9GVsgAEP15Y31UzAc85Kl2rPfyYi4JIDKSQ27
 5BkxudAkE8hsZHRv+UR17oUU4DQARAVNV5s8znIB8UoEI6oHn3FdhDDxQC0Yn5ps9f
 O0RyvreIWZo7ovjs8BIMI41vYsDBfjenh2DzWpEMv4oK6ZoRBlwwaIFwGNKwb2L6T3
 gMe9xw3fX7HrO8EBJlYJmY9sviejp3JhQQi+1qvJXx65dB9UM7FUrSv/14aViaam7J
 UaSq+FY+2aHsA==
Message-ID: <sashiko-outbox-256492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/bridge: dw-hdmi: set hdmi->i2c before
 i2c_add_adapter()
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, dri-devel@lists.freedesktop.org
In-Reply-To: <83CA7BC8-2D34-4958-A67C-04254BF6D85D@stu.pku.edu.cn>
References: <83CA7BC8-2D34-4958-A67C-04254BF6D85D@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:43:31 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/bridge: dw-hdmi: hardirq UAF and NULL deref on I2C add
  failure
- [Medium] drm/bridge: dw-hdmi: missing release-acquire ordering
  publishing hdmi->i2c
--

commit bf38fa847f3706c2f27f0c783ac6cff1a9c78ae9
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

drm/bridge: dw-hdmi: set hdmi->i2c before i2c_add_adapter()

This patch assigns hdmi->i2c before calling i2c_add_adapter() in
dw_hdmi_i2c_adapter(), and clears hdmi->i2c on the error path if adapter
registration fails.

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c b/drivers/gpu/drm/=
bridge/synopsys/dw-hdmi.c
> index d63cd7a9f243b..b2a2829b84a1c 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
> @@ -526,15 +526,16 @@ static struct i2c_adapter *dw_hdmi_i2c_adapter(stru=
ct dw_hdmi *hdmi)
>  	strscpy(adap->name, "DesignWare HDMI", sizeof(adap->name));
>  	i2c_set_adapdata(adap, hdmi);
> =20
> +	hdmi->i2c =3D i2c;

[Severity: Medium]
Can dw_hdmi_hardirq() observe hdmi->i2c before init_completion(&i2c->cmp)
is visible on weakly-ordered architectures?

dw_hdmi_probe() registers dw_hdmi_hardirq() with IRQF_SHARED before
calling dw_hdmi_i2c_adapter().  Moving hdmi->i2c =3D i2c ahead of
i2c_add_adapter() removes the barriers that previously separated
init_completion(&i2c->cmp) from publishing the pointer.

If a shared or HPD interrupt runs during probe and dw_hdmi_i2c_irq() reads
a non-zero HDMI_IH_I2CM_STAT0 (dw_hdmi_i2c_init() only clears and mutes
bits 0..1, whereas dw_hdmi_i2c_irq() checks all bits), complete(&i2c->cmp)
can see an uninitialized task_list and oops in hardirq context.  The
unmarked concurrent store and loads of hdmi->i2c are also a data race.

Publishing with smp_store_release(&hdmi->i2c, i2c) and pairing it with
smp_load_acquire(&hdmi->i2c) in dw_hdmi_hardirq() (passing the loaded
pointer to dw_hdmi_i2c_irq()) would order initialization and avoid the
data race.

> =20
>  	ret =3D i2c_add_adapter(adap);
>  	if (ret) {
>  		dev_warn(hdmi->dev, "cannot add %s I2C adapter\n", adap->name);
> +		hdmi->i2c =3D NULL;
>  		devm_kfree(hdmi->dev, i2c);
>  		return ERR_PTR(ret);
>  	}

[Severity: Medium]
Can freeing i2c here without synchronizing against dw_hdmi_hardirq() cause
a use-after-free or NULL pointer dereference in hardirq context?

i2c_register_adapter() exposes the adapter before device_add() and
i2c_setup_smbus_alert() can fail, so a concurrent dw_hdmi_i2c_xfer() can
start a hardware transfer and leave a pending bit in HDMI_IH_I2CM_STAT0
before i2c_add_adapter() returns an error:

CPU0                            CPU1 (<hardirq>)
dw_hdmi_i2c_adapter()
  hdmi->i2c =3D i2c
  i2c_add_adapter(adap) -> err
                                dw_hdmi_hardirq()
                                  if (hdmi->i2c)
                                    dw_hdmi_i2c_irq(hdmi)
                                      i2c =3D hdmi->i2c
  hdmi->i2c =3D NULL
  devm_kfree(hdmi->dev, i2c)
                                      i2c->stat =3D stat;  <-- use-after-fr=
ee
                                      complete(&i2c->cmp);

In addition, if hdmi->i2c =3D NULL runs between the if (hdmi->i2c) check in
dw_hdmi_hardirq() and the second load of hdmi->i2c in dw_hdmi_i2c_irq(),
dw_hdmi_i2c_irq() dereferences NULL.

Clearing hdmi->i2c with WRITE_ONCE(), calling synchronize_irq() before
devm_kfree(), and passing the single loaded pointer from dw_hdmi_hardirq()
into dw_hdmi_i2c_irq() would prevent both crashes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/83CA7BC8-2D34-4958-=
A67C-04254BF6D85D@stu.pku.edu.cn?part=3D1
