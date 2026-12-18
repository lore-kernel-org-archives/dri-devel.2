Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A95606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPgn5IAF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C968D113B8C;
	Fri, 18 Dec 2026 23:28:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49250113B89
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:28:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3231F45177;
 Fri, 18 Dec 2026 23:28:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFD2D1F000DB;
 Fri, 18 Dec 2026 23:28:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636481;
 bh=w9Rn6DjyrnqBevUyCDdEJF27QYNF6Fgai1pncjDQ2Jo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HPgn5IAFR/0+MCjpc5JkLUGlSIenadMB6hlThLydkbNRlX4cf5Q+9/frDQWgZHuuN
 DIVY92qX5YYIZ3IDWDpG0slseMGkaHAMNGtYj6/zz5xSNqRCKc8KqwghUxmdK+kAUN
 Mg71y9PgYoaf6hbY86+PlzE6VfTE9agGjpscMJTcpQDaAmDDyfECWE4oqm86GJiAB5
 jJeQMYjTRWyv/kbyGZOstfjcktZXrKToLGtH5Acdd3dD6cTZLDZrY3iqq2YNiiki6y
 ogURV/2OMBrrwB/4VWEuFlEH8nO3bynWPU/dlIRFWKy03avFiqkPS+eRNvgNIE62we
 +oYJMQzvjUMHQ==
Message-ID: <sashiko-outbox-278785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 31/70] pmdomain: qcom: cpr-common: add the CPR3
 aging measurement
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-31-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-31-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:28:00 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] pmdomain: qcom: cpr3_loop_measure_aging() restores IRQ_EN
  before IRQ_CLEAR
- [Medium] pmdomain: qcom: cpr3_loop_measure_aging() unmasks IRQs
  without disabling IRQ
- [Medium] pmdomain: qcom: cpr3_loop_request() polls inverted
  CPR_STATUS_BUSY condition
--

commit 7749aa5374e28791322cf24893de24530f118a13
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pmdomain: qcom: cpr-common: add the CPR3 aging measurement

This commit adds cpr3_loop_measure_aging() to measure silicon aging on
CPR3 controllers using the aging sensor in thread 0, filtering extreme
samples and scaling the averaged quotient difference back to the fused
gate count.

> diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/c=
pr-common.c
> index d028dadabef7e..107bc3fe3c40c 100644
> --- a/drivers/pmdomain/qcom/cpr-common.c
> +++ b/drivers/pmdomain/qcom/cpr-common.c

[ ... ]

> @@ -628,5 +631,193 @@ void cpr3_loop_ack(struct cpr3_loop *loop, bool up,=
 bool stepped,
>  }
>  EXPORT_SYMBOL_GPL(cpr3_loop_ack);
> =20
> +#define CPR3_AGING_ITERATIONS		16
> +#define CPR3_AGING_FILTER		3
> +#define CPR3_AGING_TIMEOUT_US		5000
> +
> +static int cpr3_loop_wait_idle(struct cpr3_loop *loop)
> +{
> +	u32 sts;
> +
> +	return read_poll_timeout(readl, sts, !(sts & CPR3_CPR_STATUS_BUSY),
> +				 100, CPR3_AGING_TIMEOUT_US, true,
> +				 loop->base + CPR3_REG_CPR_STATUS);
> +}

[Severity: Medium]
Is the CPR3_CPR_STATUS_BUSY poll condition in cpr3_loop_request()
inverted compared to cpr3_loop_wait_idle() here?

In commit "pmdomain: qcom: cpr-common: add the CPR3 software closed
loop", the out-of-sync recovery path polls for CPR3_CPR_STATUS_BUSY to
be set instead of cleared:

drivers/pmdomain/qcom/cpr-common.c:cpr3_loop_request() {
    ...
		cpr3_loop_enable(loop, false);
		readl_poll_timeout(loop->base + CPR3_REG_CPR_STATUS, status,
				   status & CPR3_CPR_STATUS_BUSY, 10,
				   CPR3_LOOP_TOGGLE_TIMEOUT_US);
    ...
}

Because readl_poll_timeout() stops when the condition is true, this
exits immediately while the controller is still busy (clearing IRQs and
re-enabling before reaching idle), or spins for the full 200 us timeout
while holding the driver mutex when the controller is already idle.

[ ... ]

> +	cpr3_write(loop, CPR3_REG_IRQ_EN,
> +		   CPR3_IRQ_UP | CPR3_IRQ_DOWN | CPR3_IRQ_MID);

[ ... ]

> +	cpr3_loop_enable(loop, true);

[Severity: Medium]
Can unmasking CPR3_IRQ_UP | CPR3_IRQ_DOWN | CPR3_IRQ_MID and enabling
the loop here wake a spurious CPR3 interrupt handler?

Because those three bits cover every measurement outcome, the first
aging measurement asserts the interrupt line unless the caller has
disabled the IRQ.  Later callers in this series (cpr3_cpu_aging() and
cpr_gfx_aging()) hold their mutex across aging without calling
disable_irq():

CPU0                             cpr3_irq_handler()
mutex_lock(&drv->lock)
cpr3_loop_measure_aging()
  cpr3_write(..., IRQ_EN, ...)
  cpr3_loop_enable(loop, true)
  ...                            <hardirq wakes thread>
  cpr3_write(..., IRQ_CLEAR, ...)
  ...                            mutex_lock(&drv->lock)  (blocks)
mutex_unlock(&drv->lock)
                                 cpr3_loop_request()  <-- status is 0

When the queued handler runs with CPR3_REG_IRQ_STATUS cleared, it enters
the out-of-sync loop-toggle recovery path (or issues an unsolicited
CPR3_CONT_CMD_NACK if the loop stayed stopped).  The kernel-doc for this
exported helper also omits its locking, sleepable-context, and
IRQ-disabled preconditions, and cpr3_loop_enable() sets loop->on =3D true
during polled aging.

[ ... ]

> +restore:
> +	cpr3_loop_enable(loop, false);
> +	cpr3_write(loop, CPR3_REG_IRQ_EN, loop->irq_en);
> +	cpr3_write(loop, CPR3_REG_RO_MASK(0), loop->ro_mask[0]);

[ ... ]

> +	cpr3_write(loop, CPR3_REG_SENSOR_OWNER(aging->sensor),
> +		   cpr3_loop_sensor_owner(desc, aging->sensor));
> +	cpr3_write(loop, CPR3_REG_IRQ_CLEAR,
> +		   CPR3_IRQ_UP | CPR3_IRQ_DOWN | CPR3_IRQ_MID);

[Severity: Medium]
Should CPR3_REG_IRQ_CLEAR run before restoring CPR3_REG_IRQ_EN to
loop->irq_en?

Aging measurements latch status bits in CPR3_REG_IRQ_STATUS without
clearing them, and a cpr3_loop_wait_idle() timeout can jump to restore
while a measurement is still in flight.  Writing loop->irq_en first,
when non-zero from an earlier cpr3_loop_arm(), leaves those stale aging
interrupts armed across register restoration and can trigger a spurious
interrupt before the controller is back in closed-loop state.

Masking CPR3_REG_IRQ_EN to 0 first, restoring the controller registers,
clearing CPR3_REG_IRQ_CLEAR, and restoring CPR3_REG_IRQ_EN last would
match the clear-before-enable ordering used in cpr3_loop_init() and
cpr3_loop_arm().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D31
